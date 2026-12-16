// learn in a web browser: the page's part (README.md).
//
// learn.js and learn.wasm are Zeitlos's learn, built for the web
// (make -C sw/apps/learn web in the Zeitlos source). They read the
// courses as learn on Zeitlos does, from its packs in /opt/ark (edu, the
// Ark's; edu-zeitlos, Zeitlos's own) -- here the folder /ark, made below
// from data/manifest.json: every course's folders and files, each
// course.cfg filled in and the rest empty until learn first looks into
// the course; then its bundle (data/c/...) is fetched and fills them.
// Learners and progress are /data, kept in the browser (IndexedDB).

(function () {
	'use strict';

	var ROOT = '/ark';
	var params = new URLSearchParams(location.search);
	var status = document.getElementById('status');
	var manifest = null;
	var courses = {};			// "pack/course": the manifest's course
	var loaded = {};			// "pack/course": its files are here
	var loading = {};			// "pack/course": its fetch, under way

	function say(t) { if (status) status.textContent = t; }

	function courseOf(path) {
		if (path.indexOf(ROOT + '/') !== 0) return null;
		var p = path.slice(ROOT.length + 1).split('/');
		var key = p[0] + '/' + p[1];
		return p.length > 1 && courses[key] ? key : null;
	}

	// ?lesson=ID: a lesson by its id (learn's: course/unit/.../lesson), a
	// link to share; its course is its id's first part
	function wantedLesson() {
		var id = params.get('lesson');
		return id && /^[A-Za-z0-9_-]+(\/[A-Za-z0-9_-]+)+$/.test(id) ? id : null;
	}

	// ?course=ID (or the course of ?lesson=): the course of that folder's
	// name (the first pack's)
	function wanted() {
		var id = params.get('course');
		var lesson = wantedLesson();
		if (lesson) id = lesson.split('/')[0];
		if (!id) return null;
		if (courses[id]) return id;			// pack/course
		for (var pk in manifest.packs) if (manifest.packs[pk].courses[id]) return pk + '/' + id;
		return null;
	}

	function mkdirs(FS, p) {
		var parts = p.split('/').filter(Boolean), cur = '';
		parts.forEach(function (d) {
			cur += '/' + d;
			try { FS.mkdir(cur); } catch (e) { /* there */ }
		});
	}

	function skeleton(FS) {
		mkdirs(FS, ROOT);
		Object.keys(courses).forEach(function (name) {
			var c = courses[name], base = ROOT + '/' + name;
			mkdirs(FS, base);
			c.dirs.forEach(function (d) { mkdirs(FS, base + '/' + d); });
			c.files.forEach(function (f) { FS.writeFile(base + '/' + f, ''); });
			FS.writeFile(base + '/course.cfg', c.cfg);
		});
	}

	function fill(name) {
		if (loaded[name]) return Promise.resolve(true);
		if (loading[name]) return loading[name];
		var c = courses[name];
		loading[name] = fetch('data/' + c.bundle).then(function (r) {
			if (!r.ok) throw new Error(c.bundle + ': ' + r.status);
			return r.json();
		}).then(function (files) {
			var FS = Module.FS, base = ROOT + '/' + name;
			Object.keys(files).forEach(function (f) {
				var v = files[f];
				if (typeof v === 'string') FS.writeFile(base + '/' + f, v);
				else FS.writeFile(base + '/' + f, Uint8Array.from(atob(v.b64), function (ch) { return ch.charCodeAt(0); }));
			});
			loaded[name] = true;
			delete loading[name];
			return true;
		}).catch(function (e) {
			console.error('learn: ' + name + ': ' + e);
			delete loading[name];
			return false;
		});
		return loading[name];
	}

	// learnt progress kept in the browser, soon after it is written
	var saveTimer = 0;
	function persist() {
		clearTimeout(saveTimer);
		saveTimer = 0;
		Module.FS.syncfs(false, function (e) { if (e) console.error('learn: keeping /data: ' + e); });
	}

	var Module = window.Module = {
		canvas: document.getElementById('canvas'),
		learnArgs: [],
		print: function (t) { console.log(t); },
		printErr: function (t) { console.warn(t); },
		locateFile: function (f) { return f; },
		setStatus: function () { },

		// web/web.c in the Zeitlos source asks these
		learnPending: function (path) {
			var name = courseOf(path);
			if (!name) return false;
			// the catalogue reads every course.cfg: those are here already
			if (path === ROOT + '/' + name + '/course.cfg') return false;
			Module.learnLang = courses[name].lang;
			return !loaded[name];
		},
		learnFetch: function (path) {
			var name = courseOf(path);
			return name ? fill(name) : Promise.resolve(true);
		},
		learnSaved: function () {
			if (!saveTimer) saveTimer = setTimeout(persist, 400);
		},
		learnClosed: function () {
			Module.FS.syncfs(false, function () { location.reload(); });
		},
		// the lesson on learn's screen (its id), or '': the address is kept
		// a link to it, ?lesson=ID, to copy and share; the address's other
		// words (light, quiet) stay
		learnShowing: function (id) {
			try {
				var q = new URLSearchParams(location.search);
				if (id) { q.set('lesson', id); q.delete('course'); }
				else q.delete('lesson');
				var s = q.toString().replace(/%2F/g, '/');
				history.replaceState(null, '', location.pathname + (s ? '?' + s : '') + location.hash);
			} catch (e) { /* an address that cannot change: no link, nothing else */ }
		},

		preRun: [function () {
			var FS = Module.FS;
			FS.mkdir('/data');
			FS.mount(IDBFS, {}, '/data');
			addRunDependency('learn-data');
			FS.syncfs(true, function (e) {
				if (e) console.error('learn: reading /data: ' + e);
				try { FS.mkdir('/data/learn'); } catch (x) { /* there */ }
				removeRunDependency('learn-data');
			});
			skeleton(FS);
			// ?course=ID (or ?lesson=ID): that course opens at once, its files fetched now
			var want = wanted();
			if (want) {
				addRunDependency('learn-course');
				fill(want).then(function () { removeRunDependency('learn-course'); });
			}
		}],
		onRuntimeInitialized: function () {
			document.body.classList.add('running');
			Module.canvas.focus();
		},
		onAbort: function (what) { say('learn stopped: ' + what); document.body.classList.remove('running'); }
	};

	function args() {
		var a = ['--data', '/data/learn'];
		if (params.has('light')) a.push('--light');
		if (params.has('quiet')) a.push('--quiet');
		// the course to open, if one (its pack with it), then every pack
		// (a folder of packs)
		var want = wanted();
		if (want && wantedLesson()) a.push('--lesson', wantedLesson());		// and in it that lesson
		if (want) a.push(ROOT + '/' + want);
		a.push(ROOT);
		return a;
	}

	// what the browser keeps for itself otherwise (learn's keys)
	window.addEventListener('keydown', function (e) {
		if (/^F([1-9]|10|12)$/.test(e.key) || e.key === 'Backspace' || e.key === 'Tab') e.preventDefault();
	}, true);
	document.addEventListener('visibilitychange', function () {
		if (document.visibilityState === 'hidden' && saveTimer) persist();
	});
	Module.canvas.addEventListener('contextmenu', function (e) { e.preventDefault(); });
	Module.canvas.addEventListener('pointerdown', function () { Module.canvas.focus(); });

	// a phone's or a tablet's keyboard: the ⌨ button brings it up; what is
	// typed goes to learn as the keys a keyboard sends (SDL takes them)
	function touchKeyboard() {
		var btn = document.getElementById('kbd'), inp = document.getElementById('kbd-in');
		if (!btn || !inp) return;
		var lastTrusted = 0;
		function send(type, code, ch) {
			var o = { bubbles: true, cancelable: true, keyCode: code, which: code, charCode: type === 'keypress' ? code : 0 };
			if (ch) o.key = ch;
			var e = new KeyboardEvent(type, o);
			// older engines ignore keyCode in the constructor
			['keyCode', 'which', 'charCode'].forEach(function (k) {
				try { Object.defineProperty(e, k, { get: function () { return o[k]; } }); } catch (x) { }
			});
			window.dispatchEvent(e);
		}
		function key(code) { send('keydown', code); send('keyup', code); }
		window.addEventListener('keypress', function (e) { if (e.isTrusted) lastTrusted = Date.now(); }, true);
		inp.addEventListener('beforeinput', function (e) {
			if (Date.now() - lastTrusted < 50) { e.preventDefault(); return; }	// its keys came already
			if (e.inputType === 'deleteContentBackward') { key(8); e.preventDefault(); }
			else if (e.inputType === 'insertLineBreak' || e.inputType === 'insertParagraph') { key(13); e.preventDefault(); }
		});
		inp.addEventListener('input', function () {
			var t = inp.value;
			inp.value = '';
			if (Date.now() - lastTrusted < 50) return;
			for (var ch of t) {
				var c = ch.codePointAt(0);
				send('keydown', c >= 97 && c <= 122 ? c - 32 : c, ch);
				send('keypress', c, ch);
				send('keyup', c >= 97 && c <= 122 ? c - 32 : c, ch);
			}
		});
		inp.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); } });
		btn.addEventListener('click', function (e) {
			e.preventDefault();
			if (document.activeElement === inp) inp.blur(); else inp.focus();
		});
		if (window.matchMedia && matchMedia('(pointer: coarse)').matches) document.body.classList.add('touch');
	}
	touchKeyboard();

	say('Loading the courses…');
	fetch('data/manifest.json', { cache: 'no-cache' }).then(function (r) {
		if (!r.ok) throw new Error('data/manifest.json: ' + r.status);
		return r.json();
	}).then(function (m) {
		manifest = m;
		Object.keys(m.packs).forEach(function (pk) {
			Object.keys(m.packs[pk].courses).forEach(function (c) { courses[pk + '/' + c] = m.packs[pk].courses[c]; });
		});
		Module.learnArgs = args();
		say('Loading learn…');
		var s = document.createElement('script');
		s.src = 'learn.js';
		s.onerror = function () { say('learn.js could not be loaded.'); };
		document.body.appendChild(s);
	}).catch(function (e) {
		say('The courses could not be loaded: ' + e.message);
	});
})();
