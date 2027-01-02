# Changelog

## [2.0.0](https://github.com/X3ru4/nvim-setup/compare/v1.25.0...v2.0.0) (2027-01-02)


### ⚠ BREAKING CHANGES

* remove build support from vpack

### Features

* add lazy loading on_keys/on_cmds, build support and refactor plugin API ([54aa658](https://github.com/X3ru4/nvim-setup/commit/54aa658c9bcb4562f2730547d7ce07e4d52d2abe))
* **render-markdown:** add RenderMarkdown command to the plugin configuration. ([87a53ee](https://github.com/X3ru4/nvim-setup/commit/87a53ee758eddb80f0259b648c3af3122029fe3f))
* **snippets:** add placeholder for count in Lua benchmark snippet ([5f613ac](https://github.com/X3ru4/nvim-setup/commit/5f613ac611618ed5965503e074bdd498ede68b59))
* **tabline:** use fallback icon when MiniIcons is not available ([6316b87](https://github.com/X3ru4/nvim-setup/commit/6316b874ee99ec8562c7f0bea3834b0c65186d5f))
* **vpack:** add lazy loading utilities and support for event/key/command triggers ([b117aa6](https://github.com/X3ru4/nvim-setup/commit/b117aa6dfad6c297a1e523480e641a4d78cef760))
* **vpack:** auto-load plugin modules and expose vpack global ([6935f97](https://github.com/X3ru4/nvim-setup/commit/6935f971594cba8278f26521e229f5e947f4f730))
* **vpack:** pass plug data to build functions and simplify load ([ad9639f](https://github.com/X3ru4/nvim-setup/commit/ad9639f9b934e36c99b6f7117a689ae05921d956))
* **vpack:** support on_require plugin dependencies and track loaded plugins ([a6cc775](https://github.com/X3ru4/nvim-setup/commit/a6cc77543d5efa423e6612807e00e152361abd0f))


### Bug Fixes

* avoid truncating buffers before the current one when width is exceeded ([29d875e](https://github.com/X3ru4/nvim-setup/commit/29d875e712bb8c545d12463c2a49e963067e7643))
* **base46:** correct theme loader reference from base47 to base46 ([909f84d](https://github.com/X3ru4/nvim-setup/commit/909f84da5b5724bc12a737b97cff359eb7594fb7))
* **base46:** use everforest_light default and correct theme selection ([dffd5ac](https://github.com/X3ru4/nvim-setup/commit/dffd5ac65e11f6f0bae0a5c5720998301cf380c7))
* **vpack:** correct on_cmds callback, track load state, forward build event ([b72d3ab](https://github.com/X3ru4/nvim-setup/commit/b72d3ab6699c1356e28133d0212b7bb9c9978993))


### Code Refactoring

* remove build support from vpack ([007fe27](https://github.com/X3ru4/nvim-setup/commit/007fe27ec98e68f6bdb49a2c0c0e89c932f11aac))

## [1.25.0](https://github.com/X3ru4/nvim-setup/compare/v1.24.0...v1.25.0) (2026-12-28)


### Features

* **blink-cmp:** add &lt;C-d&gt; mapping to scroll documentation up and disable &lt;C-b&gt; ([ec81176](https://github.com/X3ru4/nvim-setup/commit/ec81176486e5028e57023e4a741a499fc91ff55d))
* **config:** replace custom tabline with nvim-cokeline plugin ([0d773f7](https://github.com/X3ru4/nvim-setup/commit/0d773f7d88c5797efdf1f44de444be012625a30a))
* **hipatterns:** add PERF, OPTIMIZE, BUG, and REVIEW patterns to MiniHipatterns ([7ee05f6](https://github.com/X3ru4/nvim-setup/commit/7ee05f666557b684a366000445e6052eff312fbf))
* improve tabline formatting with unique head paths and better truncation and highlights ([6623c06](https://github.com/X3ru4/nvim-setup/commit/6623c063c73764efee3ef8e77b5bfa392b76d8ce))
* **input:** set input window width to a fixed 25 columns ([fff7a6e](https://github.com/X3ru4/nvim-setup/commit/fff7a6e9bf5a2265b97aff421a386146eb5784e5))
* **keymaps:** improve focus buffer mapping to delete all non-fzf buffers ([348b90b](https://github.com/X3ru4/nvim-setup/commit/348b90bb93c9e7552fc70f17f1f38f9b9beac20c))
* **lsp-progress:** avoid overlap of progress window on cmdline ([ad9f639](https://github.com/X3ru4/nvim-setup/commit/ad9f639ab58b945c66820e5f3ec14eb222aa0377))
* **lsp-progress:** display LSP progress in a floating window on the editor edge ([d5cba42](https://github.com/X3ru4/nvim-setup/commit/d5cba420ba50f73c243acd3abf03afa59fdc3644))
* **messages:** increase default message height, add pager config, and style message border with new border layout ([958a9a1](https://github.com/X3ru4/nvim-setup/commit/958a9a1c25c089d9a76955a847273f44481cb694))
* **mini/ai:** update LSP keybindings from al/il/ah/ih to ak/ik/aj/ij ([728cc20](https://github.com/X3ru4/nvim-setup/commit/728cc2026636f2f1290b13dfb89f4249d8b44d66))
* **mini/indentscope:** enable try_as_border by default ([b44213b](https://github.com/X3ru4/nvim-setup/commit/b44213b716660732553ba30d82da193a4e8341b7))
* **multicursor:** support visual mode and new &lt;leader&gt;a mapping for multicursor ([8b563e0](https://github.com/X3ru4/nvim-setup/commit/8b563e07f94d3550422e0ad693c0688fc89890f5))
* **nvim-cokeline:** add underline to focused tabs ([f996d05](https://github.com/X3ru4/nvim-setup/commit/f996d057ab59328d6a94089467ad13e3fbe1b343))
* **statusline:** cache mode and LSP status, update highlight groups ([1b5f8b4](https://github.com/X3ru4/nvim-setup/commit/1b5f8b41fd981d7a770acd2e6570c1a44295fba4))
* **statusline:** use • separator instead of : for range display in statusline coordinates. ([9c9bd0c](https://github.com/X3ru4/nvim-setup/commit/9c9bd0c2fbaf006fed8a985989e06c521e30836b))
* **tabline:** add current buffer indicator and blend TabLineBuffer background ([a60f834](https://github.com/X3ru4/nvim-setup/commit/a60f834bea174bbec37b18623ef2d34546bc5a9c))
* **tabline:** display "[No Buffer]" when no buffers are listed ([6dfce94](https://github.com/X3ru4/nvim-setup/commit/6dfce9485255cf3e0942388433f38cde134bd338))
* **terminil:** add &lt;leader&gt;tb mapping to open terminal below split ([4bfb306](https://github.com/X3ru4/nvim-setup/commit/4bfb306c2ebcd97978e8ca520bfd17ce5fde2cc0))
* **terminil:** adjust terminal split height to 30% ([ca1f55d](https://github.com/X3ru4/nvim-setup/commit/ca1f55df650edab7b8c56ca1e4acea42ba730fbb))
* **ui:** add coordinates display to status line for visual selections ([e6e6639](https://github.com/X3ru4/nvim-setup/commit/e6e6639b95a3703b0375622c4151501316812cab))
* **ui:** add custom tabline implementation with buffer and tab indicators ([3ebf74f](https://github.com/X3ru4/nvim-setup/commit/3ebf74f0b2de3695a07d948e8589880781b4a65b))
* **vpack:** add plugin loader with on‑event support and cleanup capability ([0fa5f6e](https://github.com/X3ru4/nvim-setup/commit/0fa5f6ef7dd48489118843098ed411cc1fbcceac))


### Bug Fixes

* Fix &lt;leader&gt;qa keymap to quit all without force ([ae55886](https://github.com/X3ru4/nvim-setup/commit/ae55886eeb02ca2f2f0474b774553849ad8a53a8))
* **GenTermuxColor:** perform file write and reload synchronously ([6788589](https://github.com/X3ru4/nvim-setup/commit/67885893182e0850182dda7c89b180bb22813ef3))
* **input prompt:** correct cursor for multibyte defaults and buffer cleanup ([b216a74](https://github.com/X3ru4/nvim-setup/commit/b216a745a84cf020979acb802ab3b01cabf579ca))
* **input:** only return first line and correctly set default text ([bfbf9a3](https://github.com/X3ru4/nvim-setup/commit/bfbf9a39e1aa896f5e44afe010ad989644c215ba))
* **input:** set filetype of input buffer to 'input' ([f4f46a9](https://github.com/X3ru4/nvim-setup/commit/f4f46a9c5f275e7f21bec78c8d63d399eb7be6c5))
* make vim.ui.input close properly and add nowait to mappings ([a60fc70](https://github.com/X3ru4/nvim-setup/commit/a60fc701c59bfa81927327d2316260ce0e9a0d69))
* **snippet/lua:** correct time output formatting in Lua snippet ([301de0d](https://github.com/X3ru4/nvim-setup/commit/301de0d1f1317bbcf688d17795afa2e3eb221ae7))
* **statusline:** correct visual selection length calculation ([226636c](https://github.com/X3ru4/nvim-setup/commit/226636cb25a3229a6994826766d91b2a0b07186a))
* **statusline:** guard against nil searchcount values ([ef3ad00](https://github.com/X3ru4/nvim-setup/commit/ef3ad0021bd56e48bb2a0f80188f680949120d42))
* **tabline:** correctly identify the current buffer when rendering tabline ([8453bbc](https://github.com/X3ru4/nvim-setup/commit/8453bbc0a6d718f7ba3124feb9ce13f2e3ef012a))
* **tabline:** fix off‑by‑one error in section truncation logic ([3e2ad5f](https://github.com/X3ru4/nvim-setup/commit/3e2ad5f9da29614cb341283db53d6638eea8fcc0))
* **tabline:** properly update tabline on buffer changes and fix unique prefix logic for correct scrolling and display resolution ([f5d4281](https://github.com/X3ru4/nvim-setup/commit/f5d4281bf862ee474a1bbf2d0cab36f7e119f887))
* **tabline:** set showtabline before tabline in BufEnter ([105f296](https://github.com/X3ru4/nvim-setup/commit/105f29613ae739ccdba656ba63451d1d56b291ca))
* update TabLine before file changes by adding BufFilePre autocommand ([d6ea173](https://github.com/X3ru4/nvim-setup/commit/d6ea173153fa088c4ac22603b4b8e109e99524a1))

## [1.24.0](https://github.com/X3ru4/nvim-setup/compare/v1.23.0...v1.24.0) (2026-11-27)


### Features

* add &lt;leader&gt;N multi‑cursor mapping and Ctrl‑up/down navigation ([7be18b2](https://github.com/X3ru4/nvim-setup/commit/7be18b2a64eb43deab80adda6157b54a398b66a2))
* add blinkcmp appearance options and icon_gap, clean up vime config ([b3c47c5](https://github.com/X3ru4/nvim-setup/commit/b3c47c58ab75fba3b478212ee0a229756d06e95d))
* add custom tabline implementation and remove nvim-cokeline plugin ([ff3127c](https://github.com/X3ru4/nvim-setup/commit/ff3127c2f1966722991c47a87e78c2efa599de7c))
* add multicursor support with &lt;leader&gt;n and arrow key navigation ([8ec8094](https://github.com/X3ru4/nvim-setup/commit/8ec80947bc7d5babf86dc2a81e98b005bcdc1534))
* add paste highlight and adjust yank highlight ([0f36c3c](https://github.com/X3ru4/nvim-setup/commit/0f36c3ccd6cc3ff9f7410d6350ada87fcfb30c69))
* **ALL:** add configuration without using Nerdfont ([6f0dde6](https://github.com/X3ru4/nvim-setup/commit/6f0dde67089566c491abb04718e0cf6b0e646857))
* **alpha-nvim:** add function keybind support for dashboard buttons ([8ff5910](https://github.com/X3ru4/nvim-setup/commit/8ff5910aebc345b4cfe83b5459de493888ecde47))
* **base46:** add theme picker via &lt;leader&gt;cc ([61a799a](https://github.com/X3ru4/nvim-setup/commit/61a799a0f6aa710a966a6704f64f65d0ee41eca9))
* **base46:** allow passing custom options to base46.setup and set default theme to gruvbox_light ([0713df7](https://github.com/X3ru4/nvim-setup/commit/0713df790febc1b635c3dbca9ec7c24d33d55667))
* **base46:** switch default theme from gruvbox_light to ayu_mirage ([76155b5](https://github.com/X3ru4/nvim-setup/commit/76155b527626f80573a3756c613c0e450f4dc2c9))
* **blink, mini:** use vim.g.indent_guide_char instead in mini.indentscope and blink.indent configuration ([9b6eaa2](https://github.com/X3ru4/nvim-setup/commit/9b6eaa23ce9c9227cb6d60bb54e73b51d7cfae4c))
* **blink.cmp:** add git source ([d735077](https://github.com/X3ru4/nvim-setup/commit/d7350771dc5ebbd19572965187961119b68153dc))
* **blink:** enable motion wrap for &lt;C-b&gt;/&lt;C-S-b&gt; and update indent guide ([e051456](https://github.com/X3ru4/nvim-setup/commit/e051456b3b991a922ce6c0859c8244adc61144c1))
* **cmp:** allow configurable icon gap in the completion menu (default to 1) ([97e249a](https://github.com/X3ru4/nvim-setup/commit/97e249a5b3971474eba216610717f47d178c863d))
* **config/input:** auto-resize window on longer lines ([0fcfe02](https://github.com/X3ru4/nvim-setup/commit/0fcfe0252dd66ea52de211eefacffd47a429ed99))
* **config:** add message UI enhancements and keybindings ([1862556](https://github.com/X3ru4/nvim-setup/commit/1862556f52f46b799e1b97687a79c5cedaeade27))
* **keymaps:** add &lt;leader&gt;bf to focus buffer by closing others ([d4beea1](https://github.com/X3ru4/nvim-setup/commit/d4beea1dbcde6f9cb8f70fa713f00a01ebcb93d2))
* **keymaps:** add escape after Ctrl+s to exit insert mode to improve workflow usage ([310ee61](https://github.com/X3ru4/nvim-setup/commit/310ee610dcbe5b5d15e2e3a1ffb395164ff1c556))
* **keymaps:** add tab navigation shortcuts (tt, th, tl, tc) ([61b4d87](https://github.com/X3ru4/nvim-setup/commit/61b4d87d52ead336f5a1876ded310d2d387a4d6a))
* **l like this:** i like this ([19de160](https://github.com/X3ru4/nvim-setup/commit/19de16036bdcb88698b6fb85294d2e0cfa2f3bab))
* **lsp:** fallback diagnostic icons and update virtual text prefix ([d0939bc](https://github.com/X3ru4/nvim-setup/commit/d0939bc3932d96ec9030f566a2582bbeaf3352ec))
* **lsp:** replace fidget.nvim with a custom LSP progress UI and remove the plugin. ([9a84452](https://github.com/X3ru4/nvim-setup/commit/9a8445242cfa58582ab095a260bd5548dfeb569e))
* **lua:** add time label and unit to snippet output ([056b568](https://github.com/X3ru4/nvim-setup/commit/056b56833debab9f0b32e2eeabf7c2ec2c5e9f27))
* **message:** add 'mm' keybinding to hide messages and group LspProgress autocmd ([a6ce679](https://github.com/X3ru4/nvim-setup/commit/a6ce679055f7925343dbba39ddcf6fc13c869bde))
* **mini.icons:** auto-select icon style based on nerdfont support ([6b91b41](https://github.com/X3ru4/nvim-setup/commit/6b91b41a985588b6594c03442d96ba7b00bd3232))
* minimalism ([5522714](https://github.com/X3ru4/nvim-setup/commit/552271419402751a7d66d0c85d0d3e2c58baa9ed))
* **nvim-treesitter-textobject:** correct loop/conditional navigation keys and add textobject shortcuts ([56ebb90](https://github.com/X3ru4/nvim-setup/commit/56ebb903ba5e7beda30a1e4fa6d620f30af2cf6a))
* **oil:** add completion option to vim.ui.input() ([68cfba2](https://github.com/X3ru4/nvim-setup/commit/68cfba29be37ffa57042ea5d3064b1913a874d75))
* **options-extra:** add vim.g.indent_guide_style option with 5 char styles ([23b0a30](https://github.com/X3ru4/nvim-setup/commit/23b0a30cad9850a1a98ef9e476595f9d71a23768))
* **options-extra:** change indent_guide to blink ([11f7788](https://github.com/X3ru4/nvim-setup/commit/11f778898b0066b1abf34ececd080210559d51be))
* **options-extra:** set indentation guide to mini and style to middle ([740beb7](https://github.com/X3ru4/nvim-setup/commit/740beb73bfffa143dbae1c64fa6f5861444a1346))
* **plugins:** add terminil.nvim plugin with lazy load configuration ([4fce738](https://github.com/X3ru4/nvim-setup/commit/4fce7387cae4046d1296d5e8966b9ee2ea96753f))
* show 'Unknown' for empty parent folder and update highlight ([7d4643b](https://github.com/X3ru4/nvim-setup/commit/7d4643bbb1345ff04afb57cbdb009955c9aa267a))
* show terminal icon for terminal buffers in statusline ([7f4e73d](https://github.com/X3ru4/nvim-setup/commit/7f4e73db61ac576a1af46450de6ddc0e010152f4))
* **snippets:** add benchmark snippet for Lua ([5ae8a76](https://github.com/X3ru4/nvim-setup/commit/5ae8a764522689549b75370ba00fa27036c5bba6))
* **statusline:** add 'Confirm' mode mapping for 'r?' ([3812a57](https://github.com/X3ru4/nvim-setup/commit/3812a5781fa171333c478d50824066388fb994ad))
* **statusline:** display current file name in statusline instead of file type ([acc7600](https://github.com/X3ru4/nvim-setup/commit/acc7600ea1553e73e44a75f0da3cb6d997018095))
* **statusline:** display cursor position with mode icon and update separators; remove helpview ([5e74d81](https://github.com/X3ru4/nvim-setup/commit/5e74d8137bd478b31ac5b74b8c3439da5a497ead))
* **statusline:** replace modified symbol and simplify separator provider ([979066f](https://github.com/X3ru4/nvim-setup/commit/979066f4b5dd52b2ddf75f370bba208676543373))
* **statusline:** show line:col and filename in terminal buffers ([780a3fd](https://github.com/X3ru4/nvim-setup/commit/780a3fdc58dcfb4a40beae10ea0c749206eee1dd))
* **statusline:** show parent folder in the status line. ([f7df94a](https://github.com/X3ru4/nvim-setup/commit/f7df94aaf9596ef24eab4dade2bb028b4bb99780))
* **tabline:** add highlight groups for modified buffers and current tab ([bbdd911](https://github.com/X3ru4/nvim-setup/commit/bbdd911466840670a922e72de345cd651923f0c6))
* **tabline:** bold the current tab highlight ([8b875ff](https://github.com/X3ru4/nvim-setup/commit/8b875ff9d3c3ab4c9a4cc6d196655af2406f9480))
* **theme:** add custom highlight for ErrorMsg and OkMsg ([f8e88fb](https://github.com/X3ru4/nvim-setup/commit/f8e88fbf6be247ba45d5f33499a626bcd0a04fac))
* **tree-sitter-manager:** add nerdfont, min_width, min_height options and remove nohighlight ([eea5c80](https://github.com/X3ru4/nvim-setup/commit/eea5c808723fe3a58bd5ecbf8a9b3ce153415209))
* **ui:** add custom vim.ui.input and dynamic cmdheight handling in autocmds to improve UI interaction and command line behavior. ([563d406](https://github.com/X3ru4/nvim-setup/commit/563d406b4ec8fcc4caf58974f1688454a7dc9fac))
* **ui:** display unique buffer prefixes with underline in nvim‑cokeline ([2010396](https://github.com/X3ru4/nvim-setup/commit/20103966dd4012d6f915b242d750c774fb97a419))


### Bug Fixes

* &lt;leader&gt;n/N mapping now performs search and clears highlights atomically ([7682d4b](https://github.com/X3ru4/nvim-setup/commit/7682d4b509cefe52a2b41769dd83cee5cda64c4e))
* **base46:** use nve.base46_cmp_style for cmp_style in theme configuration ([29e928f](https://github.com/X3ru4/nvim-setup/commit/29e928f21cf322ed70ed9d3e474b3bd665100e09))
* **blink:** adjust key mappings to avoid conflict and correct motion direction ([9e822b7](https://github.com/X3ru4/nvim-setup/commit/9e822b773b32cdc92f9c3666129d3d3cea878bde))
* cursorline toggling on insert leave and add missing autocmd descriptions ([38f8798](https://github.com/X3ru4/nvim-setup/commit/38f8798bd743750858972a789abab2e603d6209b))
* **heirline:** add TabEnter event ([6db9168](https://github.com/X3ru4/nvim-setup/commit/6db9168ffad1bf04f89652c0ad9df68622800fbc))
* **heirline:** update file info on TabEnter instead of BufReadPre ([0ee6e30](https://github.com/X3ru4/nvim-setup/commit/0ee6e30f2d8e786efc0e7cc760ff40cb53773f58))
* **heirline:** update FileInfo on ColorScheme changes ([a4c7466](https://github.com/X3ru4/nvim-setup/commit/a4c7466b4efb8f8fb329a7c93f4e0b3f7f75afa5))
* **heirline:** use absolute path to show correct folder name in statusline ([ef804b8](https://github.com/X3ru4/nvim-setup/commit/ef804b80265e0dfe18d44157165dbb330493f252))
* **keymaps:** correct up/down movement mapping strings to avoid escape issues ([bfd2d10](https://github.com/X3ru4/nvim-setup/commit/bfd2d1023ba8155a98da83b6872986dfa8ad55fa))
* **keymaps:** trailing error in `j` keymap ([13a8b7e](https://github.com/X3ru4/nvim-setup/commit/13a8b7e6f78cf49dcecc91ca612084e540f31887))
* **line:** line ([f89d0d4](https://github.com/X3ru4/nvim-setup/commit/f89d0d47f5f7446161b76d159d108c5021157c98))
* **message:** defer message window configuration to avoid immediate UI updates ([27756bd](https://github.com/X3ru4/nvim-setup/commit/27756bd544045f1356bebce8094384c6d3b30da9))
* **nvim-cokeline, keymap:** close button will use default color instead ([d87e25d](https://github.com/X3ru4/nvim-setup/commit/d87e25dd16c5d882b7428d7871b362f9d832ce69))
* **statusline:** enable mode change redraw and correct modes table syntax ([fd8364b](https://github.com/X3ru4/nvim-setup/commit/fd8364b5933c9895f272d6bcdb6f697f74106ccb))
* **termux:** throw error on termux-reload-settings failure ([9bf1f66](https://github.com/X3ru4/nvim-setup/commit/9bf1f66b99eeaee7f563b78d6688185abbd6e280))
* Use dofile instead of vim.cmd.luafile in LoadHlConfig command to load highlights configuration. ([727ac53](https://github.com/X3ru4/nvim-setup/commit/727ac5352544e40d37074e296d1f8dc857a55b73))
* **utils/highlight:** return true only when highlight exists ([66467d3](https://github.com/X3ru4/nvim-setup/commit/66467d31100ab9b8059fb6712daa2dc9772bf305))
* **zpack:** enable default confirmation prompt ([017b792](https://github.com/X3ru4/nvim-setup/commit/017b7924f10a9b29521f5e2dbc9a2caf40132230))

## [1.23.0](https://github.com/X3ru4/nvim-setup/compare/v1.22.0...v1.23.0) (2026-10-14)


### Features

* add color conversion utilities to highlight module ([f7c2951](https://github.com/X3ru4/nvim-setup/commit/f7c2951b7f248b70f0f3791b8de62c79f32b386b))
* add diagnostic signs, custom float prefixes, and new hover/diagnostics key mappings. ([d937e47](https://github.com/X3ru4/nvim-setup/commit/d937e4794e7629ac13103ddbb7208f0473f02845))
* add MiniDiffOverChange highlight for mini.diff and restore NormalFloat styling ([421dc60](https://github.com/X3ru4/nvim-setup/commit/421dc604bf764dd8debffd7b2a134e37dbf23a34))
* auto-exit visual mode after format via &lt;leader&gt;cf ([5c8c7b9](https://github.com/X3ru4/nvim-setup/commit/5c8c7b9d179de0b3fd6cae62f99ed114aaec63d7))
* **boole:** add maximum_loop option to infinite loop detection ([308c71e](https://github.com/X3ru4/nvim-setup/commit/308c71ec149c94b187985593dff2e42c8fb66e22))
* **commands:** add GenTermuxColor and refactor LoadHlConfig for better usability ([264b93c](https://github.com/X3ru4/nvim-setup/commit/264b93cef6a1747edf0727d9e617540ececc98ec))
* **config:** add new ui_style 'combine' with custom border configuration ([33673da](https://github.com/X3ru4/nvim-setup/commit/33673da065e4766fe7a26fbb59f055c44e05fa17))
* **config:** update mode highlight icons to use Function, Added, and Removed instead of DiagnosticSignInfo/Ok/Error ([8bae348](https://github.com/X3ru4/nvim-setup/commit/8bae34806bb9f4f7e0c4f3a94a81537ff0bc73af))
* **diff:** use simple block sign for all diff hunks ([e6ff701](https://github.com/X3ru4/nvim-setup/commit/e6ff701bb0d163b04cf1909d557248d0eef76dc2))
* **lsp:** add LSP rename mapping and clarify document symbols description ([6e0c714](https://github.com/X3ru4/nvim-setup/commit/6e0c7143d5f4a1933651b867df7d0c11081f6152))
* **nerdy:** add prompt to Nerdy icons picker ([cfd28e1](https://github.com/X3ru4/nvim-setup/commit/cfd28e16da0cb82c7665632423036315a040bdca))
* **oil:** swap key mappings for opening oil home and oil ([758707d](https://github.com/X3ru4/nvim-setup/commit/758707de88ccaa9b586606fe491c83050b3ea031))
* **pack:** add nerdy.nvim and update several plugin revisions ([095df50](https://github.com/X3ru4/nvim-setup/commit/095df50c501235aa62d67a7f3a30d2996c26e80c))
* **plugins:** add nerdy.nvim for selecting nerd icons via fzf ([0670475](https://github.com/X3ru4/nvim-setup/commit/06704753efa75ec62134ca5ab1117b19e11cc38c))
* **theme:** switch default to gruvchad and bold MiniIndentscopeSymbol ([aa01e2d](https://github.com/X3ru4/nvim-setup/commit/aa01e2d5dcbbc0ae9b4fff57bd3f6546a1903031))
* **tiny-cmdline:** add input command type for user commands ([016d194](https://github.com/X3ru4/nvim-setup/commit/016d1947d53cc6df97881c0b1fedfe91d6eb9f6e))


### Bug Fixes

* **colorscheme:** add module_name to theme spec and fix default theme detection ([0b87d5b](https://github.com/X3ru4/nvim-setup/commit/0b87d5b30a46584fd6ae6228c796f82ffb646f66))
* **commands:** correct typo in GenTermuxColor error message. ([049cfa2](https://github.com/X3ru4/nvim-setup/commit/049cfa2a7d0258b1fa1cf00cddcf9203997419a5))

## [1.22.0](https://github.com/X3ru4/nvim-setup/compare/v1.21.0...v1.22.0) (2026-10-02)


### Features

* add options-extra config module for colorscheme and UI settings ([9da6252](https://github.com/X3ru4/nvim-setup/commit/9da6252fcfd9d5609cb0f1f974f0641c5da1a80f))
* **config:** add hlchunk indent guide option and color aliases to base46 theme ([c6d8da7](https://github.com/X3ru4/nvim-setup/commit/c6d8da79fd544f8f3ee080e776d31c3d6379c9b8))
* **config:** change default indent guide to mini ([2dc0a7d](https://github.com/X3ru4/nvim-setup/commit/2dc0a7d0bc9312f06860a1770639a5c760ef20ef))
* **hlchunk:** add error_sign option to disable error sign ([5706c93](https://github.com/X3ru4/nvim-setup/commit/5706c93594d3a32412a2b3abe25c444ad0932cf1))
* **mini.indentscope:** add try_as_border option for border detection ([f444ad6](https://github.com/X3ru4/nvim-setup/commit/f444ad64433965dc0862e5a6450747d5c30c2ab1))
* **plugins:** add hlchunk.nvim and refactor highlight alias setup ([bfb9905](https://github.com/X3ru4/nvim-setup/commit/bfb990505ad300a0b4d4b0bd8d163d8a4720c029))
* **ui:** add ui_style setting to control window borders and completion appearance ([e9fbce7](https://github.com/X3ru4/nvim-setup/commit/e9fbce70a0688ba92adba2711ba580c56f8f4a0a))


### Bug Fixes

* **fzf-lua:** fzf-lua highlight not loadded ([12a9750](https://github.com/X3ru4/nvim-setup/commit/12a9750ad61e6b3961966ec234f2ddb199b95364))
* **fzf-lua:** hide preview title in highlights ([e7601f3](https://github.com/X3ru4/nvim-setup/commit/e7601f3f3fffc6eb7f9bd6e6520e497df7eb383a))

## [1.21.0](https://github.com/X3ru4/nvim-setup/compare/v1.20.0...v1.21.0) (2026-09-27)


### Features

* add MiniDiff overlay toggle and MiniGit keybindings ([db4b986](https://github.com/X3ru4/nvim-setup/commit/db4b9867a3e721d155a2dc45edc1878045b0a682))
* **base46:** add MiniIndentscopeSymbol highlight group to theme configuration ([8412dcb](https://github.com/X3ru4/nvim-setup/commit/8412dcb445a6714ca426301a90fe0a5a2c131408))
* **blink:** change default indent guide characters to thinner '▏' and add indent_at_cursor option ([614e3ba](https://github.com/X3ru4/nvim-setup/commit/614e3ba2dd10278cdfb71c4ee90989bb3f7f2b77))
* **boole.nvim:** add cycle `continue` and `break` ([1de84ba](https://github.com/X3ru4/nvim-setup/commit/1de84baddb540f2fe46a7c288e0fef3077566cfa))
* enable indent guides at cursor by default ([2cfe3d1](https://github.com/X3ru4/nvim-setup/commit/2cfe3d17704e5d09dd61c32b01520bbf7600e7b5))
* **fzf-lua:** `FzfLuaTabTitle` highlight support ([31196e1](https://github.com/X3ru4/nvim-setup/commit/31196e16822a610625cbe7240788b6987bb8098b))
* **indent:** enable blink indent guide with custom characters and styling ([e075503](https://github.com/X3ru4/nvim-setup/commit/e0755032b63708950cccd83fcac6a5624a64a96b))
* **lsp:** add title to signature help keymap and diagnostic float keymap ([3b36d40](https://github.com/X3ru4/nvim-setup/commit/3b36d40af016d31483e17a91721cdabb5f373430))
* **mini.indentscope:** add keybinding to toggle indent guides ([0fceb73](https://github.com/X3ru4/nvim-setup/commit/0fceb73bf86ae3f705b0c2f728acb85eca68bdea))
* **oil:** add storage path to special_dir mapping ([6472067](https://github.com/X3ru4/nvim-setup/commit/6472067301af058414e6363b10499df77e0a7954))
* switch default indent plugin to mini.indentscope with bold symbol ([f0f8c88](https://github.com/X3ru4/nvim-setup/commit/f0f8c881d15def63f7ce415bbab9b26bc89439c5))
* **usercmds:** add bang to LoadHlConfig to disable highlight cache ([0d7f569](https://github.com/X3ru4/nvim-setup/commit/0d7f569085c62142a889bae614a6267a6234c6a3))


### Bug Fixes

* correct macro detection and diagnostic condition in heirline statusline ([eadbff8](https://github.com/X3ru4/nvim-setup/commit/eadbff83c8b4600d1b078a784854c3a9e822c689))
* correct new file behavior and clean up dashboard button commands ([e56c919](https://github.com/X3ru4/nvim-setup/commit/e56c919a47e9f3fec93c1265c6b051be1aa1871b))
* **oil:** improve @&lt;name&gt; handling and error message ([db57ced](https://github.com/X3ru4/nvim-setup/commit/db57ced7352f82462fc9e27623c655b2530bf047))

## [1.20.0](https://github.com/X3ru4/nvim-setup/compare/v1.19.0...v1.20.0) (2026-09-22)


### Features

* add vim.g.plugin_indent to toggle blink.indent or mini.indentscope indentation support ([c104191](https://github.com/X3ru4/nvim-setup/commit/c104191992cc112a797a2b4bdeee4df5a55c79eb))
* **oil:** add @ syntax for quick opening of special directories and stdpath shortcuts ([7f1fbfa](https://github.com/X3ru4/nvim-setup/commit/7f1fbfa5fe97186ef50e88b7cc891e30bd54864e))

## [1.19.0](https://github.com/X3ru4/nvim-setup/compare/v1.18.0...v1.19.0) (2026-09-22)


### Features

* add BlinkIndent and BlinkIndentScope for indent indicators ([4105bf9](https://github.com/X3ru4/nvim-setup/commit/4105bf9e8d74d9ebf842f07ce669c49748125f78))
* **alpha-nvim:** prompt for new file name in dashboard button ([4055539](https://github.com/X3ru4/nvim-setup/commit/40555393e4e1cdca7b9f5469c02cfeb28618141d))
* **blink.indent:** add &lt;leader&gt;ci keybinding to toggle indent guides ([56effd3](https://github.com/X3ru4/nvim-setup/commit/56effd3ec6afc481163e208d1ab7f405a94bc1e4))
* **config:** change default colorscheme variant to base46-gruvchad ([0ae862c](https://github.com/X3ru4/nvim-setup/commit/0ae862c4d6a30d37ea20969d63af2406642cf5d9))
* **fidget:** use animated progress icons with rotation period ([756c1f9](https://github.com/X3ru4/nvim-setup/commit/756c1f979109ad67794735b44a5f7a716008b7f6))
* **fzf-lua:** enable preview and fullscreen for symbols picker ([8fb4cc5](https://github.com/X3ru4/nvim-setup/commit/8fb4cc551353b33a6fb12bc3e5f8ba4634c67ce8))
* **heirline:** add support for niI/niR/niV mode mappings and names ([c066d60](https://github.com/X3ru4/nvim-setup/commit/c066d60566aed902662470785a2d2c8f31d6282c))
* **indentation:** replace Mini IndentScope with BlinkIndent for clearer indentation visuals. ([43cf2ad](https://github.com/X3ru4/nvim-setup/commit/43cf2adef8d6d5c0ea84fd08ae8ac535bb0f4d0b))
* **mini.tabline:** load plugin on TabNew and TabEnter events ([339fae5](https://github.com/X3ru4/nvim-setup/commit/339fae5d077cde173d4e3489822b484ff47245f9))
* **tiny-cmdline:** add checkhealth command to command line plugin ([60d44c8](https://github.com/X3ru4/nvim-setup/commit/60d44c8d116c445a176a89650875697138756ed4))
* **tiny-cmdline:** update icons for colorscheme and cmdline entries ([fff89cf](https://github.com/X3ru4/nvim-setup/commit/fff89cf7e1514b4968067f0cdb4b11a3b26e737e))
* **ui:** update tiny-cmdline icon and title highlight ([c749fb0](https://github.com/X3ru4/nvim-setup/commit/c749fb0a3060d24c43883c58dd14179d6d5f952f))
* update tiny-cmdline icons and highlight links ([ae75930](https://github.com/X3ru4/nvim-setup/commit/ae7593073c8416727cd559595a8f4e06c7c08be1))


### Bug Fixes

* **diagnostics:** remove unnecessary global definitions from Lua config ([134bbbd](https://github.com/X3ru4/nvim-setup/commit/134bbbd6b937c5b03d9022933baaa2721f35b528))
* **fidget:** automatically override vim.notify via fidget.setup configuration ([6ea8e7e](https://github.com/X3ru4/nvim-setup/commit/6ea8e7ea17b84c213cee05f541d6df597713bda9))
* **plugins:** load mini.icons eagerly instead of lazily ([2b9e055](https://github.com/X3ru4/nvim-setup/commit/2b9e0552489737e772462e820ce3177ea2a7dc06))

## [1.18.0](https://github.com/X3ru4/nvim-setup/compare/v1.17.0...v1.18.0) (2026-09-15)


### Features

* **config:** change default colorscheme variant to everforest ([8f76b2b](https://github.com/X3ru4/nvim-setup/commit/8f76b2bd76322c83c0949ca0c38ccb7e4af2b0bf))
* **ui:** display '?' placeholder for unknown file icons and revert mini.icons to default config ([ac2fa33](https://github.com/X3ru4/nvim-setup/commit/ac2fa33c4fbdb1ebc4201ef236ebf8a4df7f8049))


### Bug Fixes

* **fzf-lua:** replace placeholder ellipsis with proper Unicode character for UI truncation ([5ee3a1f](https://github.com/X3ru4/nvim-setup/commit/5ee3a1fcb253815fbc8bb147bf79ac612c5ec914))
* **heirline:** correctly show "Unknown" when filetype is empty using case‑sensitive comparison ([9013f47](https://github.com/X3ru4/nvim-setup/commit/9013f47abb51450bde6a3c767fa97d3eab25c534))
* **heirline:** show correct icon for insert, command, and terminal modes ([d180afe](https://github.com/X3ru4/nvim-setup/commit/d180afe6e54e9a474cbc31a0ad1b09aa9853b86b))
* **highlights:** use String color for Yank highlight and raise blend ([bf51cad](https://github.com/X3ru4/nvim-setup/commit/bf51cadcbc5bc15fe0c754b1bf12ff3680698cbb))
* remove stray trailing quote from filetype provider ([984f1ed](https://github.com/X3ru4/nvim-setup/commit/984f1ed60c3337158fb3f0e0498ca0bd9a80647a))

## [1.17.0](https://github.com/X3ru4/nvim-setup/compare/v1.16.0...v1.17.0) (2026-09-14)


### Features

* **config:** set colorscheme variant to gruvchad and solid doc border ([ca470f1](https://github.com/X3ru4/nvim-setup/commit/ca470f1736dfe513f63e36368b31b60282900a92))


### Bug Fixes

* reset heirline highlights on colorscheme change and improve statusline icons ([a5a7d5f](https://github.com/X3ru4/nvim-setup/commit/a5a7d5f964ea9eb4ee60ace9083031fc5508646c))

## [1.16.0](https://github.com/X3ru4/nvim-setup/compare/v1.15.0...v1.16.0) (2026-09-13)


### Features

* **fidget:** add custom progress and done icons to fidget notifications ([b90a68c](https://github.com/X3ru4/nvim-setup/commit/b90a68c6c93ca754ee03cec85290213b4f8c9ae3))
* **theme:** bold current tabline entries and italicize modified current ([0a77423](https://github.com/X3ru4/nvim-setup/commit/0a774231d4f587379e90a222cc58a89d7c080fba))
* update fidget icons for done and progress ([cb27db8](https://github.com/X3ru4/nvim-setup/commit/cb27db8fdc0dbb43fb3c7c6c7cea5f15b4dd8513))


### Bug Fixes

* **indentscope:** set draw delay to 0 for immediate visual feedback ([28bdf26](https://github.com/X3ru4/nvim-setup/commit/28bdf26ee040346ae8f040becb1c02491385f5a1))

## [1.15.0](https://github.com/X3ru4/nvim-setup/compare/v1.14.0...v1.15.0) (2026-09-12)


### Features

* default colorscheme onedark; simplify highlight hook API ([f1424d0](https://github.com/X3ru4/nvim-setup/commit/f1424d0ee4e54f7127075e4f4f627a7908d5ba6f))
* **fzf-lua:** add enter action to apply colorscheme; disable live preview ([8b4b968](https://github.com/X3ru4/nvim-setup/commit/8b4b968ef2b901712c4df8d095821e150c6d5f5d))
* **fzf-lua:** lower default window height to 65% ([b1d2192](https://github.com/X3ru4/nvim-setup/commit/b1d21927147b0a56225cf948f27ca4f415581e26))


### Bug Fixes

* **heirline:** reset highlights when loading the first colorscheme ([ae60e6d](https://github.com/X3ru4/nvim-setup/commit/ae60e6d28c77dbd6f8258f22357d3ff3f47e3a7f))
* remove rounded border from signature help and diagnostic float ([e580982](https://github.com/X3ru4/nvim-setup/commit/e5809828cadfdbba1c6be7ac07f5368877ed1760))

## [1.14.0](https://github.com/X3ru4/nvim-setup/compare/v1.13.0...v1.14.0) (2026-09-12)


### Features

* **dashboard:** move quote to header, update button shortcuts, and drop footer display ([4ed7abb](https://github.com/X3ru4/nvim-setup/commit/4ed7abbd0915c88cc0c77cad35d1782c6ce2622a))

## [1.13.0](https://github.com/X3ru4/nvim-setup/compare/v1.12.0...v1.13.0) (2026-09-12)


### Features

* **plugins:** add mini.indentscope with delayed draw and custom symbol ([ebcd144](https://github.com/X3ru4/nvim-setup/commit/ebcd144399333f6062d521268ff512c80339ea71))
* **treesitter-textobject:** add ]c/[c loop navigation keys and fix spacing ([69f05ae](https://github.com/X3ru4/nvim-setup/commit/69f05aeabf049c195d7abc7020ff82b167c712c0))


### Bug Fixes

* **heirline:** refresh LSP status on ColorScheme changes ([8a6a81c](https://github.com/X3ru4/nvim-setup/commit/8a6a81c5fdd84fdf7f5a3f66d79fab823cd64f7d))
* load explicit colorscheme variant and force mode highlight links ([bd0ee93](https://github.com/X3ru4/nvim-setup/commit/bd0ee932eba6a71ffe6023ae92ecef1899b3c9f8))

## [1.12.0](https://github.com/X3ru4/nvim-setup/compare/v1.11.0...v1.12.0) (2026-09-10)


### Features

* **deps:** add log-highlight.nvim to nvim-pack-lock.json ([f31d2d0](https://github.com/X3ru4/nvim-setup/commit/f31d2d094b02e6a85aefb07247cfac0aa557f7c2))
* **plugins:** add log-highlight.nvim plugin for *.log files ([2fe7968](https://github.com/X3ru4/nvim-setup/commit/2fe7968d103df9e38bcdcea52ce4ed9460cf8924))


### Bug Fixes

* update runtime plugin disabling and disable osc52 terminal feature ([d8fadfb](https://github.com/X3ru4/nvim-setup/commit/d8fadfba9d40a413b295e01aa1ef899162295aa4))

## [1.11.0](https://github.com/X3ru4/nvim-setup/compare/v1.10.0...v1.11.0) (2026-09-10)


### Features

* **mini:** add indentscope plugin and replace MiniExtra number spec with regex in mini.ai ([d65b102](https://github.com/X3ru4/nvim-setup/commit/d65b102d126b942256e6a30f93999a1f7a572551))

## [1.10.0](https://github.com/X3ru4/nvim-setup/compare/v1.9.0...v1.10.0) (2026-09-09)


### Features

* **blink:** add configurable ghost text support ([5082795](https://github.com/X3ru4/nvim-setup/commit/508279567bccbdb8bd019a8f34c79f12fbd3a38c))
* **config:** add dev.path option to zpack setup for local development ([9e46aca](https://github.com/X3ru4/nvim-setup/commit/9e46aca0b9944f49af3efba9582cdf5743a8d149))
* **plugins:** add smear-cursor.nvim plugin configuration ([2156698](https://github.com/X3ru4/nvim-setup/commit/2156698334cb6e5ad46ced385da0b4218f8fd265))


### Bug Fixes

* **autocmds:** stop unnecessary redraw after loading highlight config ([fad92be](https://github.com/X3ru4/nvim-setup/commit/fad92beba71e031699bd15a5a2c68ae3b6829099))

## [1.9.0](https://github.com/X3ru4/nvim-setup/compare/v1.8.0...v1.9.0) (2026-09-08)


### Features

* add icons to Alpha dashboard welcome message ([60030e9](https://github.com/X3ru4/nvim-setup/commit/60030e94e970b7ebaae8f1832169574e5f378ba4))
* **themes:** add new theme specs and fix loading path to plugins.themes ([4bfd819](https://github.com/X3ru4/nvim-setup/commit/4bfd819318f452694f175aa6ead36365c7925977))


### Bug Fixes

* **blink/pairs:** replace deprecated sem_version with version using vim.version.range('*') ([3512584](https://github.com/X3ru4/nvim-setup/commit/3512584b380b06efcc0fab638aa7fd3db16861ce))

## [1.8.0](https://github.com/X3ru4/nvim-setup/compare/v1.7.0...v1.8.0) (2026-09-08)


### Features

* **config:** change default colorscheme variant to base46-gruvchad ([c661d91](https://github.com/X3ru4/nvim-setup/commit/c661d9147346cabbfa2ef3448b228bad9364a290))
* **config:** use gruvbox_light variant and add caps support to boole ([d036921](https://github.com/X3ru4/nvim-setup/commit/d0369219b202b3a9672c4d1f42bb04fc6431e18e))

## [1.7.0](https://github.com/X3ru4/nvim-setup/compare/v1.6.0...v1.7.0) (2026-09-05)


### Features

* **ui:** remove borders from blink.cmp, set zero gap, use flat_dark cmp style ([43a0653](https://github.com/X3ru4/nvim-setup/commit/43a065319f58f900eb5bd375163c258cea251baf))

## [1.6.0](https://github.com/X3ru4/nvim-setup/compare/v1.5.0...v1.6.0) (2026-09-04)


### Features

* enable blink.cmp borders & scrollbars, solid winborder, add cmp_style ([a269fc0](https://github.com/X3ru4/nvim-setup/commit/a269fc0dbb7f664a5fbf452b9348cea394874446))
* **highlights:** add color alias system and use it in highlights ([7c51ca5](https://github.com/X3ru4/nvim-setup/commit/7c51ca5d273ad7100c04bb3aedccd1a6f858c82b))


### Bug Fixes

* correct explore button icon in alpha dashboard ([1160993](https://github.com/X3ru4/nvim-setup/commit/11609936519d11f78590da7ec5857b9ff03ed366))

## [1.5.0](https://github.com/X3ru4/nvim-setup/compare/v1.4.0...v1.5.0) (2026-09-03)


### Features

* **mini.tabline:** move tabpage_section default from left to right ([3b18c64](https://github.com/X3ru4/nvim-setup/commit/3b18c642313ce29f75f78d9105530cf0c7287d5f))
* **statusline:** show LSP indicator and hide empty diagnostics in heirline statusline ([e4f968e](https://github.com/X3ru4/nvim-setup/commit/e4f968ea1a409a7d67f9a9149694a9c14e5a4a57))

## [1.4.0](https://github.com/X3ru4/nvim-setup/compare/v1.3.0...v1.4.0) (2026-09-02)


### Features

* **cmp,ui:** change snippet trigger to ';;' and update quit button icon ([f02e292](https://github.com/X3ru4/nvim-setup/commit/f02e292f083f6fb0ccb9832c6f154d2c77b77fe1))
* **config:** update lazy status icon to sparkle emoji ([cb4f4c8](https://github.com/X3ru4/nvim-setup/commit/cb4f4c8b0b762d01d7c607e3d1357ee8f0ec99ba))


### Bug Fixes

* **config:** refresh lazy.nvim status and action icons ([da40c81](https://github.com/X3ru4/nvim-setup/commit/da40c819d62265588b0ce0361bbc033a096b2a5e))

## [1.3.0](https://github.com/X3ru4/nvim-setup/compare/v1.2.0...v1.3.0) (2026-09-01)


### Features

* **blink.cmp:** add emoji completion source with ':' trigger and fallback icon handling ([b3b4389](https://github.com/X3ru4/nvim-setup/commit/b3b438928d09b65df46c1ebfb1be6be71f5139fa))

## [1.2.0](https://github.com/X3ru4/nvim-setup/compare/v1.1.1...v1.2.0) (2026-08-31)


### Features

* add fidget.nvim for LSP progress UI and remove mini.notify plugin ([9177649](https://github.com/X3ru4/nvim-setup/commit/9177649016edd9b8f91e739ad9062e9805ba5605))
* **notify:** replace mini.notify with fidget.nvim for notifications and history shortcut ([cfbac58](https://github.com/X3ru4/nvim-setup/commit/cfbac5832ed012608136c0e72e0b30f912b1c963))


### Bug Fixes

* **boole:** remove invalid comparison operators from boolean completions ([059afdb](https://github.com/X3ru4/nvim-setup/commit/059afdb63366e28b73f737136d9bf3db29d12918))

## [1.1.1](https://github.com/X3ru4/nvim-setup/compare/v1.1.0...v1.1.1) (2026-08-30)


### Bug Fixes

* use a space as placeholder icon when MiniIcons is unavailable ([e27f276](https://github.com/X3ru4/nvim-setup/commit/e27f276ec07c484cadbead2d857101cf21be6c08))

## [1.1.0](https://github.com/X3ru4/nvim-setup/compare/v1.0.1...v1.1.0) (2026-08-29)


### Features

* **config:** enable lazy loading by default and simplify plugin setup ([f018fc2](https://github.com/X3ru4/nvim-setup/commit/f018fc2cb9b0dc0a7ef290f0254b18c8b35d4a4b))
* **heirline:** update statusline icons and bold read‑only flag ([ccb9379](https://github.com/X3ru4/nvim-setup/commit/ccb937922bdff8f9ce20a03e94a5b9309a336566))


### Bug Fixes

* **mini.notify:** stop redirecting Neovim messages and lazy‑load on VeryLazy ([a016399](https://github.com/X3ru4/nvim-setup/commit/a016399ae60cf4ad3346e22a88f6a11a6f46af6e))
* **tiny-cmdline:** enable UI2 after setting cmdheight to correct initialization order ([df6697f](https://github.com/X3ru4/nvim-setup/commit/df6697f2118fb4c8c4429edb5aa1337413e7981c))

## [1.0.1](https://github.com/X3ru4/nvim-setup/compare/v1.0.0...v1.0.1) (2026-08-29)


### Bug Fixes

* **colorscheme:** fallback to gruvchad for nil/'default' variant, strip prefix only for explicit variants ([4a12236](https://github.com/X3ru4/nvim-setup/commit/4a12236b0b84d8ccb6b6944923ddc9bb1194537b))
* **fzf-lua:** set foreground for FzfLuaCursorLine to improve visibility ([23e1b45](https://github.com/X3ru4/nvim-setup/commit/23e1b45e08b6a0f4ac2f3459f08cd83414d43735))

## 1.0.0 (2026-08-27)


### ⚠ BREAKING CHANGES

* rename Loadhl command to LoadHlConfig and update autocmds

### Features

* add cendre plugin to lazy-lock ([57b92bf](https://github.com/X3ru4/nvim-setup/commit/57b92bf3374b080cf52f302db8cd2e4dea4409b1))
* Add custom command line format and title options to tiny-cmdline plugin. ([6124612](https://github.com/X3ru4/nvim-setup/commit/6124612d3add80952136c57773e320101cf0940e))
* Add faster.nvim plugin to Lua plugins. ([79f9faa](https://github.com/X3ru4/nvim-setup/commit/79f9faa52b4670942c210c0722c7895a64acf24f))
* Added nvchad colorscheme capability. ([14a94b2](https://github.com/X3ru4/nvim-setup/commit/14a94b242cf03eea0b1309a9964f8bab810329fb))
* Aesthetic optimization ([4db4cb9](https://github.com/X3ru4/nvim-setup/commit/4db4cb9b43d8ef5317ed44c8e02237c887775561))
* **all:** optimization ([8085005](https://github.com/X3ru4/nvim-setup/commit/80850058fd202a79b994831eeee87e65cc49888a))
* **all:** optimization ([9b0922f](https://github.com/X3ru4/nvim-setup/commit/9b0922fed09bf4305bc628c68a0c058a19a5055a))
* **all:** optimization ([94ca45e](https://github.com/X3ru4/nvim-setup/commit/94ca45e56178377a7ebaaa6144b82a0a7836a287))
* **all:** update something ([9c9a98c](https://github.com/X3ru4/nvim-setup/commit/9c9a98cc4b71eaede7b57f194c92c5332d0b239b))
* change a few things ([744396a](https://github.com/X3ru4/nvim-setup/commit/744396a406b4fc13a1fddb7205d66057cbbd40db))
* **ci:** add Release Please workflow for automated releases ([b4c2e28](https://github.com/X3ru4/nvim-setup/commit/b4c2e289b07fc5288b82306428565fceecabda16))
* **colorscheme:** add flume.nvim plugin configuration ([2133ea5](https://github.com/X3ru4/nvim-setup/commit/2133ea59fbeff7f2cd1ef126110e1032b2c67065))
* **colorscheme:** add nvchad base46 configuration with catppuccin theme ([5a17f62](https://github.com/X3ru4/nvim-setup/commit/5a17f6279bc155aa8be32e2d6b3f41f8b7ed8084))
* **config:** remove unnecessary diagnostics configuration. ([782bb37](https://github.com/X3ru4/nvim-setup/commit/782bb37862ae62000dfba73a2846732ccb003c4c))
* configure nvim-lint to support Lua with luacheck ([b5e2f3b](https://github.com/X3ru4/nvim-setup/commit/b5e2f3b9c76eb15cdc2c9b6da6cae9524f223872))
* **config:** use ember colorscheme default and disable blinkcmp borders ([b63d38e](https://github.com/X3ru4/nvim-setup/commit/b63d38e599984a9e1233ad9c0fc8d93e1c2c26ba))
* enable fullscreen mode in fzf-lua plugin by default. ([9973926](https://github.com/X3ru4/nvim-setup/commit/99739265545eb784bab2ee65e8fdb082c0f4e0e2))
* **fzf-lua:** add winborder support and enhance preview highlights ([90a71dc](https://github.com/X3ru4/nvim-setup/commit/90a71dc8fbbbd16a1a22d23b48b38d188d1d0ae7))
* **heirline:** add support for '!' mode with ModeOther and display name "Shell" ([9ccf9f4](https://github.com/X3ru4/nvim-setup/commit/9ccf9f4580abfd092b17fdbabb6a63c4d99a6348))
* **keymaps:** introduce utility.keymap and batch set keymaps ([0f641d3](https://github.com/X3ru4/nvim-setup/commit/0f641d3a51e892132cbe2fdd636eda8f799c2763))
* **lazy-lock:** Update dependencies to the latest commit hashes. ([f88bcc0](https://github.com/X3ru4/nvim-setup/commit/f88bcc0e2e4c98761d1a13ed141bebc06ae7531f))
* **lazy:** Add variant colorscheme loading and handle nvchad removal. ([a6f1b67](https://github.com/X3ru4/nvim-setup/commit/a6f1b6749d8f5970d0683f8305a05139856e6173))
* **lazy:** Update dependencies to latest commits. ([5852b2c](https://github.com/X3ru4/nvim-setup/commit/5852b2c01cb089b609063cdfef0e6392c0ff665c))
* **lsp:** add rust-analyzer ([0e986d6](https://github.com/X3ru4/nvim-setup/commit/0e986d651e6f22d4c146bd4f4e034d77b8bf41a7))
* **lua/plugins/colorscheme:** Add Ember theme to colorscheme plugin. ([f01514a](https://github.com/X3ru4/nvim-setup/commit/f01514adc41caef1207ceda420f780a7754d4be1))
* **lua/plugins:** Add blink pairs plugin and remove mini pairs plugin. ([7191aef](https://github.com/X3ru4/nvim-setup/commit/7191aeff28392fb3e9dbc0b1cd11628a5e0d5774))
* **mini.ai:** Add AI-powered text objects with number and indent specifications. ([2bba87a](https://github.com/X3ru4/nvim-setup/commit/2bba87a2c14a42562702e91ecdb4f82709ef65a8))
* **mini.icons:** custom lsp snippet icon ([5fa178f](https://github.com/X3ru4/nvim-setup/commit/5fa178ff5c83dcb9a4ee490333236c15186dcd5b))
* **mini.notify:** center title by default ([475245b](https://github.com/X3ru4/nvim-setup/commit/475245b3026477c3059cad9fbcd44e5a5e728b6b))
* **mini.notify:** configure custom formatting and UI2 message hook ([4a0157c](https://github.com/X3ru4/nvim-setup/commit/4a0157c060167ecee958f67be35d5a9659a55e0e))
* more authentuc ([d79f0c0](https://github.com/X3ru4/nvim-setup/commit/d79f0c0e0a14c47f5fcdce690efbf1152bdf3517))
* **nvchad:** Add float title styling. ([9416e97](https://github.com/X3ru4/nvim-setup/commit/9416e97f05647427d2792141ff0416e7c8f69394))
* **oil:** Add support for oil-git.nvim plugin, add file and directory symbols, and provide oil winbar function. ([cfdc0c5](https://github.com/X3ru4/nvim-setup/commit/cfdc0c5aaca07c6beb9bf68bac28e1aba6a5472d))
* optimized vision ([b5c7388](https://github.com/X3ru4/nvim-setup/commit/b5c73887fd0e22230b14ea4619e3fe89f3d8f43e))
* optimized vision ([0569695](https://github.com/X3ru4/nvim-setup/commit/05696954d2dc1b3445bf3ccad979e1262263ed3e))
* **package:** Update catppuccin to latest commit. ([107d250](https://github.com/X3ru4/nvim-setup/commit/107d250779e4cfe6380be44824620d5e59aafb5e))
* **plugins:** add some plugins ([68cb5c3](https://github.com/X3ru4/nvim-setup/commit/68cb5c3cc5d321d7b6c46960e180299708383001))
* Remove nvchad theme and replace with base46. ([e9307cc](https://github.com/X3ru4/nvim-setup/commit/e9307cc60045357ad6bd1df70b2695951975633f))
* Removed highlight option for mini.surround plugin. ([ffc67ab](https://github.com/X3ru4/nvim-setup/commit/ffc67abfa88e11c26164f812ec82615ea9d4d76b))
* rename Loadhl command to LoadHlConfig and update autocmds ([3914e47](https://github.com/X3ru4/nvim-setup/commit/3914e4798f87c6b383cbc85dffffeff173c9398a))
* **textobjects:** add basic text object functionality with navigation and repeat. ([474ae30](https://github.com/X3ru4/nvim-setup/commit/474ae301d6b17e07e2c2b26aa418d6c624717ed8))
* **ui:** change window border style from rounded to solid ([cc7d0c1](https://github.com/X3ru4/nvim-setup/commit/cc7d0c176b72a743267a676da09d5b25a12d6ea8))
* **ui:** switch to base46 colorscheme, use rounded window borders and default blinkcmp borders ([2b168fe](https://github.com/X3ru4/nvim-setup/commit/2b168fe6053f02739aee9e9e14288f854069cd99))
* Update Heirline plugin with refined formatting. ([91960d8](https://github.com/X3ru4/nvim-setup/commit/91960d84fb05952231acf68f5fcd0158d7cb2536))
* update plugins and change the snipe.nvim title ([008b62d](https://github.com/X3ru4/nvim-setup/commit/008b62d0dc1d7d34163224bcfaf848b17bfd309c))
* Update plugins and colorscheme for consistent user experience ([76dc1c4](https://github.com/X3ru4/nvim-setup/commit/76dc1c450101f34aa234c67ebaf368222d2e99ad))
* update recommended tools and utilities. ([90307ac](https://github.com/X3ru4/nvim-setup/commit/90307ac62a404c0319ba1b56e7bdf8a06d2a2d3b))
* update theme and icons in config. ([8cbf454](https://github.com/X3ru4/nvim-setup/commit/8cbf4546160d6b0ebb204e4773057579cf65d6bd))
* visual optimization ([a717e0b](https://github.com/X3ru4/nvim-setup/commit/a717e0bb5bc7b370e7f1d76b1f5b2d310eaafbc1))
* zupdate somezig ([8c5c18b](https://github.com/X3ru4/nvim-setup/commit/8c5c18b31943ef594efe55a1cb474f8ee02802c4))


### Bug Fixes

* **colorscheme:** Update base46 color scheme to use teal instead of baby pink for SnacksIndentScope. ([d63e6f7](https://github.com/X3ru4/nvim-setup/commit/d63e6f7244af3b3400d05a308a1002fda0d2ceee))
* **fold:** correct fold column icons and remove filler character ([b48bc7f](https://github.com/X3ru4/nvim-setup/commit/b48bc7f691049c17c3ebc92830d4dd742de045d5))
* **fzf-lua:** use CursorLine background for FzfLuaCursorLine highlight ([7ebd1ba](https://github.com/X3ru4/nvim-setup/commit/7ebd1baf3e4bf46d3e52fff1fedd250285b3cf4a))
* **fzf-oil:** remove dependencies on external oil plugin. ([542a9da](https://github.com/X3ru4/nvim-setup/commit/542a9da72f36f0c16168777a785cfeeabe504f01))
* **guess-indent:** prevent auto command firing in specific filetypes ([4d0ea39](https://github.com/X3ru4/nvim-setup/commit/4d0ea396bfec609de58060d79659703c140ec2df))
* **highlights:** customize Yank highlight with colors/bold and simplify rgb_to_hex API ([9e99b16](https://github.com/X3ru4/nvim-setup/commit/9e99b16714d99f16328a4f4689d5a5729b072875))
* **lazy config:** Update dev path and disable plugin rocks. ([c6aa8d6](https://github.com/X3ru4/nvim-setup/commit/c6aa8d63e71c77d16e9398029c10878a77126b99))
* **mason:** change plugin initialization to only execute on VeryLazy event. ([9d4314c](https://github.com/X3ru4/nvim-setup/commit/9d4314c984faa7f02c961f165fd2a4055c2f43d9))
* Normalize keybinding for action execution. ([4ddc6e0](https://github.com/X3ru4/nvim-setup/commit/4ddc6e0af8bb34f7aa6d755fccbba60fd39032d8))
* **oil:** Remove unnecessary border settings. ([5b4c38d](https://github.com/X3ru4/nvim-setup/commit/5b4c38d2ab0494ef27cc38106c66eca5d26e658e))
* **oil:** use consistent escape key for closing the winbar actions menu. ([31924fe](https://github.com/X3ru4/nvim-setup/commit/31924fe301d69afae28763696196f029610878fe))
* **performance:** Update glyphs for diagnostics, LazyDev, and other plugins. ([fdb10dc](https://github.com/X3ru4/nvim-setup/commit/fdb10dc5d7e5984ae88cb4fdca83de1a3555b85e))
* **refactor blink.cmp config for compatibility with blink.cmp v2:** fix(refactor blink.cmp config for compatibility with blink.cmp v2):  ([067b9a7](https://github.com/X3ru4/nvim-setup/commit/067b9a7687afde35986bb39ba4f352b98b91137d))
* **smear-cursor:** Remove smear-cursor plugin configuration. ([478f1a4](https://github.com/X3ru4/nvim-setup/commit/478f1a40c7be0fbeea55eb525ff61f3adeccb30a))
* update mode indicators in Heirline plugins. ([60f5a6b](https://github.com/X3ru4/nvim-setup/commit/60f5a6b3728d88744e381ce199a99ae01c7f7418))
* Update oil statusline directory highlighting color ([10fab14](https://github.com/X3ru4/nvim-setup/commit/10fab1407f749a53c980aa76bda0f7e71a02dcba))
