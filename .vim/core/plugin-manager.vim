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
