/* Builds the shared sidebar nav. Each lesson page has <body data-lesson="NN">. */
(function () {
  const LESSONS = [
    ["01", "Getting Started",                        "01-getting-started.html"],
    ["02", "Variables & Quoting",                    "02-variables-and-quoting.html"],
    ["03", "User Input & Parameters",                "03-input-and-parameters.html"],
    ["04", "Arithmetic",                             "04-arithmetic.html"],
    ["05", "Conditional Statements",                 "05-conditionals.html"],
    ["06", "Case Statements",                        "06-case-statements.html"],
    ["07", "Loops",                                  "07-loops.html"],
    ["08", "Functions",                              "08-functions.html"],
    ["09", "Arrays",                                 "09-arrays.html"],
    ["10", "String Manipulation",                    "10-string-manipulation.html"],
    ["11", "I/O & Redirection",                      "11-io-redirection.html"],
    ["12", "Here Docs & Process Sub",                "12-here-docs-and-process-sub.html"],
    ["13", "Files & Directories",                    "13-files-and-directories.html"],
    ["14", "Text Processing",                        "14-text-processing.html"],
    ["15", "Process Management",                     "15-process-management.html"],
    ["16", "Signals & Traps",                        "16-signals-and-traps.html"],
    ["17", "Error Handling & Debugging",             "17-error-handling.html"],
    ["18", "Regular Expressions",                    "18-regular-expressions.html"],
    ["19", "getopts & CLI Args",                     "19-getopts.html"],
    ["20", "Capstone: Backup Tool",                  "20-capstone.html"],
  ];

  function buildSidebar() {
    const aside = document.getElementById("sidebar");
    if (!aside) return;
    const current = document.body.dataset.lesson || "";

    let html = '<div class="brand">Shell Tutor</div>';
    html += '<div class="brand-sub">A Bash scripting tutorial</div>';
    html += '<h2><a href="index.html" style="color:inherit;text-decoration:none">Lessons</a></h2><ol>';
    for (const [num, title, href] of LESSONS) {
      const active = num === current ? ' class="active"' : "";
      html += `<li><a href="${href}"${active}>${title}</a></li>`;
    }
    html += "</ol>";
    aside.innerHTML = html;

    // Inject prev/next buttons into any .nav-buttons containers
    const navs = document.querySelectorAll(".nav-buttons");
    if (!current) { navs.forEach(n => n.remove()); return; }
    const idx = LESSONS.findIndex(([n]) => n === current);
    const prev = idx > 0 ? LESSONS[idx - 1] : null;
    const next = idx < LESSONS.length - 1 ? LESSONS[idx + 1] : null;
    navs.forEach(nav => {
      nav.innerHTML =
        (prev ? `<a href="${prev[2]}">&larr; ${prev[0]}. ${prev[1]}</a>` : '<span class="placeholder">&nbsp;</span>') +
        (next ? `<a href="${next[2]}">${next[0]}. ${next[1]} &rarr;</a>` : '<span class="placeholder">&nbsp;</span>');
    });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", buildSidebar);
  } else {
    buildSidebar();
  }
})();
