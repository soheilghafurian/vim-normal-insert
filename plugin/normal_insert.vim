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
" Insert a single character before the cursor
" ---------------------------------------------------------------------------
function! s:CharBefore() abort
  let l:char = getchar()
  let l:charstr = type(l:char) == type(0) ? nr2char(l:char) : l:char
  let l:count = v:count1
  let l:text = repeat(l:charstr, l:count)
  execute "normal! i" . l:text . "\<Esc>"
  let b:normal_insert_char_before = l:charstr
  let b:normal_insert_count_before = l:count
  silent! call repeat#set("\<Plug>(NormalInsertRepeatCharBefore)", 0)
endfunction

function! s:RepeatCharBefore() abort
  if !exists('b:normal_insert_char_before') || !exists('b:normal_insert_count_before')
    return
  endif
  let l:count = v:count1 * b:normal_insert_count_before
  let l:text = repeat(b:normal_insert_char_before, l:count)
  execute "normal! i" . l:text . "\<Esc>"
  silent! call repeat#set("\<Plug>(NormalInsertRepeatCharBefore)", 0)
endfunction

" ---------------------------------------------------------------------------
" Insert a single character after the cursor
" ---------------------------------------------------------------------------
function! s:CharAfter() abort
  let l:char = getchar()
  let l:charstr = type(l:char) == type(0) ? nr2char(l:char) : l:char
  let l:count = v:count1
  let l:text = repeat(l:charstr, l:count)
  execute "normal! a" . l:text . "\<Esc>"
  let b:normal_insert_char_after = l:charstr
  let b:normal_insert_count_after = l:count
  silent! call repeat#set("\<Plug>(NormalInsertRepeatCharAfter)", 0)
endfunction

function! s:RepeatCharAfter() abort
  if !exists('b:normal_insert_char_after') || !exists('b:normal_insert_count_after')
    return
  endif
  let l:count = v:count1 * b:normal_insert_count_after
  let l:text = repeat(b:normal_insert_char_after, l:count)
  execute "normal! a" . l:text . "\<Esc>"
  silent! call repeat#set("\<Plug>(NormalInsertRepeatCharAfter)", 0)
endfunction

" ---------------------------------------------------------------------------
" <Plug> mappings
" ---------------------------------------------------------------------------
nnoremap <silent> <Plug>(NormalInsertEmptyBelow) :<C-u>call <SID>EmptyBelow(v:count1)<CR>
nnoremap <silent> <Plug>(NormalInsertEmptyAbove) :<C-u>call <SID>EmptyAbove(v:count1)<CR>
nnoremap <silent> <Plug>(NormalInsertRepeatEmptyBelow) :<C-u>call <SID>RepeatEmptyBelow()<CR>
nnoremap <silent> <Plug>(NormalInsertRepeatEmptyAbove) :<C-u>call <SID>RepeatEmptyAbove()<CR>
nnoremap <silent> <Plug>(NormalInsertCharBefore) :<C-u>call <SID>CharBefore()<CR>
nnoremap <silent> <Plug>(NormalInsertCharAfter) :<C-u>call <SID>CharAfter()<CR>
nnoremap <silent> <Plug>(NormalInsertRepeatCharBefore) :<C-u>call <SID>RepeatCharBefore()<CR>
nnoremap <silent> <Plug>(NormalInsertRepeatCharAfter) :<C-u>call <SID>RepeatCharAfter()<CR>

let &cpo = s:save_cpo
unlet s:save_cpo
