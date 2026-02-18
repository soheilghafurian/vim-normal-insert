" normal_insert.vim - Insert empty lines without leaving normal mode
" Maintainer: sghaf
" Version: 1.0

if exists('g:loaded_normal_insert')
  finish
endif
let g:loaded_normal_insert = 1

let s:save_cpo = &cpo
set cpo&vim

" ---------------------------------------------------------------------------
" Insert empty lines below the current line
" ---------------------------------------------------------------------------
function! s:EmptyBelow(n) abort
  let l:pos = getpos('.')
  keepjumps call append(line('.'), repeat([''], a:n))
  call setpos('.', l:pos)
  let b:empty_below_count = a:n
  silent! call repeat#set("\<Plug>(NormalInsertRepeatEmptyBelow)", 0)
endfunction

function! s:RepeatEmptyBelow() abort
  if !exists('b:empty_below_count')
    return
  endif
  let l:count = v:count1 * b:empty_below_count
  let l:pos = getpos('.')
  keepjumps call append(line('.'), repeat([''], l:count))
  call setpos('.', l:pos)
  silent! call repeat#set("\<Plug>(NormalInsertRepeatEmptyBelow)", 0)
endfunction

" ---------------------------------------------------------------------------
" Insert empty lines above the current line
" ---------------------------------------------------------------------------
function! s:EmptyAbove(n) abort
  let l:pos = getpos('.')
  keepjumps call append(line('.') - 1, repeat([''], a:n))
  let l:pos[1] += a:n
  call setpos('.', l:pos)
  let b:empty_above_count = a:n
  silent! call repeat#set("\<Plug>(NormalInsertRepeatEmptyAbove)", 0)
endfunction

function! s:RepeatEmptyAbove() abort
  if !exists('b:empty_above_count')
    return
  endif
  let l:count = v:count1 * b:empty_above_count
  let l:pos = getpos('.')
  keepjumps call append(line('.') - 1, repeat([''], l:count))
  let l:pos[1] += l:count
  call setpos('.', l:pos)
  silent! call repeat#set("\<Plug>(NormalInsertRepeatEmptyAbove)", 0)
endfunction

" ---------------------------------------------------------------------------
" <Plug> mappings
" ---------------------------------------------------------------------------
nnoremap <silent> <Plug>(NormalInsertEmptyBelow) :<C-u>call <SID>EmptyBelow(v:count1)<CR>
nnoremap <silent> <Plug>(NormalInsertEmptyAbove) :<C-u>call <SID>EmptyAbove(v:count1)<CR>
nnoremap <silent> <Plug>(NormalInsertRepeatEmptyBelow) :<C-u>call <SID>RepeatEmptyBelow()<CR>
nnoremap <silent> <Plug>(NormalInsertRepeatEmptyAbove) :<C-u>call <SID>RepeatEmptyAbove()<CR>

let &cpo = s:save_cpo
unlet s:save_cpo
