/* Minimal regex-based bash syntax highlighter. No external deps. */
(function () {
  const KEYWORDS = [
    "if","then","else","elif","fi","case","esac","for","in","do","done",
    "while","until","function","return","break","continue","select","time",
    "local","readonly","declare","typeset","export","unset","shift"
  ];
  const BUILTINS = [
    "echo","printf","read","cd","pwd","ls","cat","grep","sed","awk","cut",
    "sort","uniq","tr","wc","head","tail","find","xargs","tee","trap","set",
    "shopt","exit","eval","exec","source","test","let","getopts","mapfile",
    "true","false","kill","wait","jobs","fg","bg","flock","tar","gzip","du","df"
  ];

  const KW_RE  = new RegExp("\\b(" + KEYWORDS.join("|") + ")\\b", "g");
  const BI_RE  = new RegExp("\\b(" + BUILTINS.join("|") + ")\\b", "g");

  function escapeHTML(s) {
    return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
  }

  function tokenize(line) {
    // We carve the line into spans using a single-pass scanner.
    // Order matters: shebang > comment > string > variable > number > keyword/builtin.
    let out = "";
    let i = 0;
    const n = line.length;

    // Shebang only at start of first line of block — we apply per line, so check char 0–1.
    if (i === 0 && line.startsWith("#!")) {
      out += '<span class="tok-shebang">' + escapeHTML(line) + "</span>";
      return out;
    }

    while (i < n) {
      const c = line[i];

      // Comment until end of line
      if (c === "#") {
        out += '<span class="tok-comment">' + escapeHTML(line.slice(i)) + "</span>";
        return out;
      }

      // Double-quoted string (with variable interpolation, simplified)
      if (c === '"') {
        let j = i + 1;
        while (j < n && line[j] !== '"') {
          if (line[j] === "\\" && j + 1 < n) j += 2;
          else j++;
        }
        const seg = line.slice(i, Math.min(j + 1, n));
        out += '<span class="tok-string">' + escapeHTML(seg) + "</span>";
        i = j + 1;
        continue;
      }

      // Single-quoted string
      if (c === "'") {
        let j = i + 1;
        while (j < n && line[j] !== "'") j++;
        const seg = line.slice(i, Math.min(j + 1, n));
        out += '<span class="tok-string">' + escapeHTML(seg) + "</span>";
        i = j + 1;
        continue;
      }

      // Variable: $word, $1, $#, $@, $*, $?, $$, $!, ${...}
      if (c === "$") {
        let j = i + 1;
        if (line[j] === "{") {
          while (j < n && line[j] !== "}") j++;
          j++;
        } else if (/[A-Za-z_]/.test(line[j])) {
          while (j < n && /[A-Za-z0-9_]/.test(line[j])) j++;
        } else if (/[0-9@*#?$!\-_]/.test(line[j] || "")) {
          j++;
        }
        const seg = line.slice(i, j);
        out += '<span class="tok-var">' + escapeHTML(seg) + "</span>";
        i = j;
        continue;
      }

      // Word: keyword/builtin/number/plain
      if (/[A-Za-z0-9_]/.test(c)) {
        let j = i;
        while (j < n && /[A-Za-z0-9_]/.test(line[j])) j++;
        const word = line.slice(i, j);
        if (KEYWORDS.includes(word)) {
          out += '<span class="tok-keyword">' + escapeHTML(word) + "</span>";
        } else if (BUILTINS.includes(word)) {
          out += '<span class="tok-builtin">' + escapeHTML(word) + "</span>";
        } else if (/^[0-9]+$/.test(word)) {
          out += '<span class="tok-number">' + escapeHTML(word) + "</span>";
        } else {
          out += escapeHTML(word);
        }
        i = j;
        continue;
      }

      // Default: copy one char
      out += escapeHTML(c);
      i++;
    }

    return out;
  }

  function highlightBlock(pre) {
    const code = pre.querySelector("code");
    if (!code) return;
    if (code.dataset.hl === "1") return;
    code.dataset.hl = "1";
    const raw = code.textContent;
    const lines = raw.split("\n");
    code.innerHTML = lines.map(tokenize).join("\n");
  }

  function run() {
    document.querySelectorAll("pre.bash").forEach(highlightBlock);
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", run);
  } else {
    run();
  }
})();
