" Install plugins from GitHub on first launch and load them
let s:plugin_directory = expand('~/.vim/plugged')

" Clone the plugin if missing, then add it to the runtimepath
function! s:AddPlugin(github_repository) abort
  let plugin_name = split(a:github_repository, '/')[-1]
  let plugin_path = s:plugin_directory . '/' . plugin_name

  if !isdirectory(plugin_path)
    call mkdir(s:plugin_directory, 'p')
    let clone_output = system('git clone --depth=1 https://github.com/' . a:github_repository . ' ' . shellescape(plugin_path) . ' 2>&1')
    if v:shell_error
      echoerr 'Failed to clone ' . a:github_repository . ': ' . trim(clone_output)
      return
    endif
    silent! execute 'helptags ' . fnameescape(plugin_path . '/doc')
  endif

  execute 'set runtimepath+=' . fnameescape(plugin_path)
endfunction

" Pull the latest changes for every installed plugin
function! s:UpdatePlugins() abort
  for plugin_path in glob(s:plugin_directory . '/*', 0, 1)
    let plugin_name = fnamemodify(plugin_path, ':t')
    let pull_output = system('git -C ' . shellescape(plugin_path) . ' pull --ff-only 2>&1')
    echomsg plugin_name . ': ' . split(trim(pull_output), "\n")[0]
    silent! execute 'helptags ' . fnameescape(plugin_path . '/doc')
  endfor
endfunction

command! PluginUpdate call s:UpdatePlugins()

" Plugins
call s:AddPlugin('junegunn/fzf')
call s:AddPlugin('junegunn/fzf.vim')
call s:AddPlugin('yegappan/lsp')
call s:AddPlugin('dense-analysis/ale')
call s:AddPlugin('tpope/vim-fugitive')
call s:AddPlugin('airblade/vim-gitgutter')
call s:AddPlugin('tpope/vim-surround')
call s:AddPlugin('tpope/vim-repeat')
