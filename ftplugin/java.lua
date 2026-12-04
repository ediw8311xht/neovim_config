

require("java").setup({
  spring_boot_tools = {
    enable = true,
    version = '1.55.1',
    path = nil,
    auto_install = true,
  },
})

vim.lsp.config("jdtls", { 
  settings = {
    eclipse = {
      downloadSources = true,
    },
    maven = {
      downloadSources = true,
    },
    implementationsCodeLens = {
      enabled = true,
    },
    referencesCodeLens = {
      enabled = true,
    },
    references = {
      includeDecompiledSources = true,
    },
  }
})
vim.lsp.enable('jdtls')


local java_leader_mappings = {
   n = {
    A   = { group="[java]" },
    Ai  = { desc="[java] ui",          lua_call="require('java').profile.ui()", },
    Ax  = { desc="run main",           cmd="JavaRunnerRunMain", },

    AX  = { group="run/build", },
    AXx = { desc="[args] run main ",   default=":JavaRunnerRunMain ", },
    AXb = { desc="build workspace",    cmd="JavaBuildBuildWorkspace", },
    AXm = { desc="run current method", cmd="JavaTestRunCurrentMethod", },

    x   = { group="[java] simple", },
    xx  = { desc="[java] exec",       default=Bind(ExecuteScript, "basic_java.sh") },
    xX  = { desc="[java] exec args",  default=':lua ExecuteScript( "basic_java.sh", ' },
   },
 }

-- KeyMapSetter2(java_leader_mappings, '', true, true) 
KeyMapSetter2(java_leader_mappings, '<leader>', true, true)

--- automatically creates getter and setter for an attribute
--- hi
FN.setreg("f", '"ayeB"byeGkS\18b get \18a\27BvUhxA() {\13return this.\18a;\13}\13\13void set \18a\27BvUhxA(\18b \18a) {\13this.\18a = \18a;\13}\27A\13', '')

--[[

macro for setting getter/setter
"ayeB"byeGkSb get aBvUhxA() {return this.a;}void set abvUhxA(b a) {this.a = a;}



initialize vars
02W"ayeW"byt;€ý5vU"cyeu

getters setters
opublic a getc() {return this.b;}public void setc(a b) {this.b = b;}
--]]
