/* Copied from mahmadi-ops/MATH-53, assets/custom.js. */

/* Render math in MathJax-Pagella so equations match the TeX Gyre Pagella
   body text set in custom.css.

   PreTeXt builds its MathJax configuration in mathjax_startup.js and assigns
   it to window.MathJax; it offers no hook for the font. This script is a
   parser-blocking <script> at the end of <body>, so it runs before that
   deferred module executes: we intercept the assignment, add the font, and
   then step out of the way so MathJax can replace the config object with its
   own API as usual. MathJax resolves 'mathjax-pagella' to
   @mathjax/mathjax-pagella-font on the same CDN it is loaded from. */
(function () {
    function withPagella(config) {
        if (config && typeof config === "object") {
            config.output = Object.assign({}, config.output, { font: "mathjax-pagella" });
            closeVectorGap(config);
        }
        return config;
    }

    // Since version 4.1 of the Pagella formula font, the arrow of \vec is measured in
    // a way that leaves a gap in front of the letter under it. Once MathJax is ready,
    // give the arrow the measure it had before: it stays where it is over the letter,
    // and the gap closes.
    function closeVectorGap(config) {
        var startup = config.startup = Object.assign({}, config.startup);
        var ready = startup.ready;
        startup.ready = function () {
            if (ready) {
                ready.apply(this, arguments);
            } else {
                window.MathJax.startup.defaultReady();
            }
            try {
                var arrow = window.MathJax.startup.document.outputJax.font.getChar("normal", 0x20D7);
                var options = arrow && arrow[3];
                if (options && options.sk && options.dx && !arrow[2]) {
                    options.dx -= options.sk;
                    options.sk = 0;
                }
            } catch (error) {
                // Leave the font as it is.
            }
        };
    }

    if (window.MathJax) {
        // Load order changed under us; the config is already there to patch.
        withPagella(window.MathJax);
        return;
    }

    Object.defineProperty(window, "MathJax", {
        configurable: true,
        get: function () {
            return undefined;
        },
        set: function (config) {
            Object.defineProperty(window, "MathJax", {
                value: withPagella(config),
                writable: true,
                configurable: true,
                enumerable: true,
            });
        },
    });
})();
