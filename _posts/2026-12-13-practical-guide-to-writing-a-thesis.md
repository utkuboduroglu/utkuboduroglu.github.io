---
title: Practical guide to writing a thesis
author: utku
---

# Table of Contents

1.  [Getting started](#org0d556a8)
2.  [The art of asking for help](#org4a0b3e9)
3.  [Conveniences with emacs](#org9f9b607)
    1.  [Narrowing](#org7b40981)
    2.  [Language servers (TeXlab)](#org947d37e)
    3.  [Convenience plugins](#org40e1993)
4.  [Strategies for editing with git](#org3098385)
    1.  [Staging](#org0a6c3a0)
    2.  [Branching](#orgb817db5)
    3.  [Bisecting](#orgd9264f4)
    4.  [Stashing](#org9564651)
    5.  [Revert](#org05d1a64)
    6.  [Regex magic](#orgac2e778)
    7.  [Github workflows for sanity checks](#org30801ed)
    8.  [&hellip;and beyond!](#org986b62b)
5.  [Emacs config](#org2f1965d)


<a id="orgfdd3b63"></a>

## Introduction

**Disclaimer**: I've intended for this post to go out *much sooner*, though
I'm sure you wouldn't be surprised if I said that life got in the way.
In any case, I'm pushing this "draft" version of this post in the
hopes that I can get out to help some friends have an easier time with
writing their theses.  I will be adding significant changes to the
content over the coming weeks, so keep an eye out for that.

I've spent the past year of my life working on and writing a Master's
thesis for my Mathematics degree at TUM.  You can [check it out
here]({{ '/assets/misc/utku-masters-thesis.pdf' | absolute_url }}).
Instead of talking about the math in that document, I want to give
details on the project management process, starting from scratch and
coming up with a finalized document, and how some specific tools I've
used helped me out immensely throughout the process.  Specifically, I
want to talk about some of the more capricious aspects of typesetting
in LaTeX, how `git` is an amazing tool and helps developing *anything
in plaintext* immensely, and some of the typesetting "strategies" you
can get away with that you couldn't otherwise.

Before we begin, I'd like to point out one thing in particular: the
correct tool for typesetting and producing a document in LaTeX is *the
tool you are the most productive with*.  If you are productive using
Overleaf and taking notes on a tablet, there's nothing you need to
change.  Similarly, if you're productive taking notes on pen and paper
and just reproducing them verbatim on your computer afterwards, that
is totally fine.  The point I'm trying to make is that everyone will
have a method that suits them and an *interface* with which they feel
comfortable.  If you believe that your current setup serves your needs
and don't feel the need to change anything, then this post has already
served its purpose.  Feel free to read on, but I won't be upset if you
click off :)

With that being said, I think looking at other setups for the same
task often helps give you new ideas for what you can incorporate onto
your system, and sometimes highlights fixes for problems you thought
were unfixable.  In such cases, one can often get away with partially
implementing these fixes to their current setups, i.e., you don't need
to follow everything I highlight below to a T (tee?) to fix a problem
you have that I have highlighted.

For the rest of this post, I will highlight my very barebones workflow
of emacs and git, how these two tools have helped me keep track of my
project, and some of the strategies I've had to learn the hard way and
deployed throughout the writing process to either experiment,
backtrack, debug or otherwise "project manage" with.


<a id="org0d556a8"></a>

## Getting started

This section is for introducing the tools we'll be using, some basic
commands and whatnot.  It's not meant to be an extensive tutorial on
how to install the programs etc.  There are already plenty of great
tutorials and references online that outline this in excruciating
detail.  I'll only provide the rough outlines for how I would suggest
one get started with using these tools.  Throughout this post, I'll
assume you're working on a GNU/Linux distribution of some kind, though
this advice will obviously extend to any sort of operating system
you're on, whether it be Windows, MACOSX, some BSD flavor etc.  The
only requirement to follow along with the getting started bit is to be
able to install [emacs](https://www.gnu.org/software/emacs/) and [git](https://git-scm.com/) onto your system.

Usually, you would do this through a package manager in your OS, such
as `apt` for Debian-based systems, `pacman` or `pamac` for Arch-based ones
etc.  If all else fails, you can build both programs from source by
downloading the source code from the links above[^1].  If one prefers,
there are GUI frontends for `git` which make the process of learning and
using git more straightforward, though if you take my advice, I would
highly recommend you use the `magit` package for emacs which lets you
use git from emacs.  It's an amazing package that I can't recommend
enough.

[^1]: [This post](https://opensource.com/article/21/11/compiling-code)
    is a nice jumping off point for building from source.  Note that
    it is obviously simplified to show the basic use cases, but most
    commonly the most you need to do is run some prebuild step (such
    as calling `./configure` or running some build tool such as GNU
    Make, CMake, Ninja etc.).

I would recommend playing along with both programs after installing.
Git is notoriously confusing the first time you get to use it, so
there are plenty of tutorials geared towards teaching you the basics
by getting you to *fail as much as possible, as quickly as possible*.  I
would go as far as to say that the only good way to learn git is to
use it as much as you can and make irreversible errors along the way.
It's learning by trial and *error*.  To this end, [the *simple git guide*](https://rogerdudler.github.io/git-guide/)
is a great brief introduction to the most commonly used commands to
acclimate you with the tool, and this [interactive game](https://learngitbranching.js.org/) puts you in
situations where you use a significant portion of the capabilities of
the program.  I would highly recommend both, especially since they are
so fun. 

For the case of Emacs, it comes built-in with a tutorial: you can
access it by `M-x help-with-tutorial` (where you first input the
keystroke `Alt+x`, followed by typing that string of letters, and
hitting return), which takes you through the basic concepts of
movement, yanking and killing, windows, buffers, frames, modes and so
on.  Don't be disparaged by the number of new concepts introduced for
what seems like a simple text editor, you don't need to be able to use
all of these features starting out.  I would recommend that you check
out the [following tutorial](https://github.com/james-stoup/emacs-org-mode-tutorial) for setting up an **org-mode workflow** (short
for organizational mode) where you can set up an item agenda and
create templates for yourself.  Summarizing how powerful org-mode is
and its immense interoperability with the incredibly varied number of
emacs plugins would be impossible to do in a single paragraph, and
definitely way out of scope for this post.  You can check out [this
video](https://www.youtube.com/watch?v=6yRhWG28-84) for the basics of org-mode, [this video](https://www.youtube.com/watch?v=0g9BcZvQbXU) for incorporating with
org-babel, and of course the Org Mode manual in emacs itself.

Starting out, I would recommend a low-stakes project (such as the org
mode primer above): something that won't be an issue if you lose a lot
of progress, but also something with enough complexity and difficulty
that you can pick up on the nuances of the tools you're using.  For
example, I would recommend reproducing a project you've already made
in emacs, whether it be rewriting some parts of code, or transcribing
a document to a `.tex` file etc.  I would somewhat advise against just
writing a document outright at first, and if you are going to do that,
I would recommend you take frequent backups somewhere so that if
something *does go wrong*, you can easily recover.  Emacs itself isn't
that dangerous or anything, but it's certainly easy to shoot yourself
in the foot with `git`.


<a id="org4a0b3e9"></a>

## The art of asking for help

A specific feature of both git and emacs are their *extensive
documentation*.  Both programs come with such in-depth documentation
that searching there often resolves a lot of the questions one has
while working.  Don't be discouraged to ask for help, as there are a
lot of powerful features for both, and it would be unrealistic to
expect yourself to remember everything at once, especially starting
out.

You can access the documentation for git by running `git help`.  By
running `git help -a`, you can access the list of commands that exist.
For commonly used commands, you can further ask for details by running
`git help <command>`. For example, here are the first lines of the Git
manual for `git commit`:

    GIT-COMMIT(1)                      Git Manual                     GIT-COMMIT(1)
    
    NAME
         git-commit - Record changes to the repository
    
    SYNOPSIS
         git commit [-a | --interactive | --patch] [-s] [-v] [-u[<mode>]] [--amend]
                    [--dry-run] [(-c | -C | --squash) <commit> | --fixup [(amend|reword):]<commit>]
                    [-F <file> | -m <msg>] [--reset-author] [--allow-empty]
                    [--allow-empty-message] [--no-verify] [-e] [--author=<author>]
                    [--date=<date>] [--cleanup=<mode>] [--[no-]status]
                    [-i | -o] [--pathspec-from-file=<file> [--pathspec-file-nul]]
                    [(--trailer <token>[(=|:)<value>])...] [-S[<keyid>]]
                    [--] [<pathspec>...]
    
    DESCRIPTION
         Create  a  new commit containing the current contents of the index and the
         given log message describing the changes. The new commit is a direct child
         of HEAD, usually the tip of the current branch, and the branch is  updated
         to  point  to it (unless no branch is associated with the working tree, in
         which case HEAD is "detached" as described in git-checkout(1)).

Although searching for how to use commands online is still as powerful
a tool as it'll ever be, being able to quickly look up what a command
does without leaving your terminal or workspace is incredible.

Similarly, emacs offers an extensive number of manuals, the most
invaluable for starters being the "Emacs" and "Emacs Lisp" manuals, as
these outline what emacs does and how the specific programming
language dialect that controls it works.  This makes emacs incredibly
extensible, which is one of the reasons I would recommend you give it
a try.  You can look at the installed manuals in Emacs with the
keystroke `C-h i` (which means first input `Ctrl+h`, followed by `i`).  In
fact, when starting out, I would highly recommend you follow along to
the tutorial, available through `M-x help-with-tutorial`.

Overall, I've found the best way to use these sorts of tools when you
don't have a lot of time to learn the intricacies, nor any desire to
learn so much to practically work on a project is to pick up on any
small feature that seems like it would benefit you, and constantly
refer to the help pages.  This way, you can simply come up with a tool
or feature you need, search online or through the manuals to see if it
exists, use it and then forget it until next time.  You don't need to
know what the `--no-column` flag for `git tag` does to be able to use git.
You can simply just look it up if it ever comes up.


<a id="org9f9b607"></a>

## Conveniences with emacs

I plan on delving into the specific strategies that go into using
emacs in a separate post, though I will very briefly mention emacs
features that I've discovered throughout the course of writing the
thesis that helped me immensely.


<a id="org7b40981"></a>

### Narrowing

Emacs supports a feature referred to as *narrowing*, where you can
instruct it to only show you a *section of the buffer you're editing*.
This makes it very easy to see the changes you're making to a
document, as it's the only thing visible.  For typesetting documents
where there's a significant amount of syntax (such as the case with
LaTeX), it helps to have less unnecessary information on the screen

This extends to commands you'll run on the buffer as well, which will
*only act within the narrowed region*.  This has a very important
corollary: when you're rendering LaTeX files with AuCTeX, if you have
a narrowed region, *you will only render what's in the narrowed region*.
This is an incredible feature, because it cuts down the compilation
time of your document (say, a thesis) from however many minutes down
to a few seconds.  This one feature probably saved me days, especially
during the final weeks of edits, which is usually when you make the
most changes anyway.


<a id="org947d37e"></a>

### Language servers (TeXlab)

Another incredible feature that emacs possesses (though almost every
modern editor feature this to some extent) is support for *language
servers*, which are programs that provide you with syntax highlighting,
finding definitions and declarations, searching for symbols and much
more while editing source code.  Alongside programming language
support, you can install different language servers for LaTeX.  I
recommend [TeXlab](https://github.com/latex-lsp/texlab) due to implementation related issues with other
language servers.


<a id="org40e1993"></a>

### Convenience plugins

Very briefly, emacs is an amazing program; it's also very old.  It is
always improved, though the base sometimes leaves much to be desired.
The charitable way to put it is that emacs is *old-school*; the less
charitable label one can assign is *outdated*.  To introduce some
ease-of-use improvements to emacs, I recommend that you install some
of the more popular plugins for editing documents.  In fact, I
encourage you to customize emacs with respect to the
programs/programming languages you use or habits you have (such as
language learning or note-taking).  Emacs is incredibly customizable
(I once created around 200+ anki flashcards for my cryptography final,
only by creating org-mode notes with typeset math and pictures pasted
in).

The plugins I would recommend for a minimal install are: magit,
flycheck, company, lsp-mode, vertico, orderless, and consult.  It's a
good idea to look up the projects' respective pages and tailor the
configurations to your tastes, though I'll leave a [barebones config
here](#org2f1965d) to get you started in the meantime.


<a id="org3098385"></a>

## Strategies for editing with git

Finally, to cap off this post, we can talk a bit about making edits
with `git`.  It's always a good idea to use `git` for projects where
you're either working with textual representation, or working on
documents that save to plaintext formats, as it both allows you to
keep track of your project and track the changes you've made, as well
as perform some "advanced" edits that you otherwise wouldn't perform
(or would be taking risks performing).  Let's take a look at some of
them:


<a id="org0a6c3a0"></a>

### Staging

Right off the bat, one of the most fundamental features of `git` will
help you make very daring edits: staging.  By marking files you worked
on as "good candidate for committing", you tell git that the current
edits made to a file represent the "canonical changes".  After staging
files, you're free to make more edits on top of it, and if you don't
like the changes you've introduced (or if it breaks your build, for
example), you can simply use `git restore` to get rid of the changes
you've made, without having to go back into the file and track every
change you've made in the meantime.  This mostly feels unnecessary,
but if the changes you've made took you minutes or hours and were very
involved, being able to rollback to a previous state you yourself
deemed good helps a lot, especially to reassure you.

This also allows you to make edits that might be more destructive, or
methods that might be erroneous, such as doing a project-wide search
and replace operation.  You might want to roll back changes because of
a broken build, or a typo, or what have you.  The point is that this
feature makes editing more forgiving, especially when using tools
which are unforgiving by themselves (ahem ahem LaTeX) or ones where
reverting would require significant mental effort.

This feature is especially powerful with tools like `magit`, which allow
you to throw out *sections of edits*, and commit the remaining sections,
allowing you to selectively stage and discard changes.  This is one of
its most impressive features.


<a id="orgb817db5"></a>

### Branching

A very straight-forward concept: you can work on multiple, mutually
exclusive parts of a document at once if you separate the edits into
*branches*.  This is especially useful if you need to perform a big
operation (such as swapping document templates where there are a lot
of dependencies which are very fragile) while simultaneously adding
chapters and sections.  In such cases, making commits into a separate
branch helps to advance both parts at the same time.  After finalizing
edits to a branch, you can merge it back into the main branch you were
working in by merging or rebasing, though I would highly recommend
that you solely use *rebasing* as a strategy as merges are more
destructive than necessary.


<a id="orgd9264f4"></a>

### Bisecting

One of the main features that make `git` shine as a tool is the fact
that it keeps track of the "history" of your project.  Every change
you've made to a project is in a graph, and you can revisit previous
versions of your project any time you want.  This feature is behind
the convenience offered to you by "bisecting": by performing a binary
search on the history of commits you've introduced, you can locate
*exactly where you've introduced a specific change you're looking for*.
By presenting `git` with a change where your project is in a "bad
state", and one where it's in a "good state", you can pinpoint exactly
which commit introduced the bad change, and by reading the diff of the
commit, you can discern exactly which line(s) led to the bad change.
This is immensely useful if you're trying to locate a commit where you
wrote something incorrect, or if your build system stopped working.
For LaTeX specifically, this is very useful if you've introduced
various packages at various times and suspect you're running into
issues with conflicts.


<a id="org9564651"></a>

### Stashing

Stashing is the act of creating a "temporary commit" for the changes
you've made since the last commit.  It's convenient to use when you
need to checkout another branch or commit.  Right off the bat, I would
*highly recommend* that you use `git apply` when applying stashes.  **Never
use** `git pop`!  It's very easy to overlook conflicts with your current
working tree and the stashed changes, and it will make everything just
that little bit more confusing.  I find it's always safer to use `git
apply` first, and depending on whether that was successful, to drop the
stash afterwards.

With that being said, stashing allows one to deploy strategies similar
to the ones above, except working on files instead of commit chains.
By stashing your current working tree, you have a recoverable point
for testing modifications.  If the changes you introduced break your
build, and you suspect the culprit is one line among many
similar-looking ones, by discarding half of your working tree at a
time and testing the build, you can perform a binary search similar to
the approach above.  By reapplying your stashes, you can revert to
when you hadn't discarded your changes, and thus can pinpoint faulty
lines.

Similarly, if you want to apply broad-scale changes to your working
tree, but don't want to commit the changes you've made because you
feel they aren't ready to be committed yet, you can stash the changes
first to fearlessly apply changes.  This is made more convenient with
the *staging strategy*, though it will come handy if you want to
preserve both the staged changes and the (dirty) working tree.  This
approach goes hand-in-hand with regex search and replace rules, or any
form of automated/wide-scale edits you want to apply to your project.


<a id="org05d1a64"></a>

### Revert

Following in the same vein as everything above, you can tell git to
revert all the changes applied in a commit with `git revert`.  By
structuring your document in changes that are highly relevant to the
commit message, and overall keeping changes self-contained, all you
need to do at times where you want to fix a mistake you've made is to
simply call revert on the commit.

Granted, one of the most difficult aspects of using `git` is *making
meaningful commits*.  Starting out, you'll probably bundle a bunch of
changes into a single commit all at once, which is perfectly fine, but
is an action that will prevent you from using the "modular" nature of
`git`.  By keeping edits small and self-contained, you make your life
easier by making it easier to revert, to bisect, to rebase; overall,
just making it easier to use the graph structure that `git` uses.

If I had to give practical tips here, it would be: *keep your edits
small, and make sure every change in the commit is highly relevant to
the commit message*.  In doing so, you get to use everything mentioned
above.  `magit` can be especially useful with this with its "granular
change staging", where you can weed out changes you've made and commit
them one by one.


<a id="orgac2e778"></a>

### Regex magic

To keep it brief, you can use tools such as `sed`, `awk`, `emacs` and many
more to write regular expressions (regex) that matches your query and
applies changes within the file.  This is great for making changes to
notation, for example, where you've typed out a latex expression to
denote a mathematical symbol that you want to standardize.  Instead of
going in and renaming every occurrence by hand, you can (if you wrote
the expressions in a more or less consistent manner) write a regex
rule to replace occurrences en masse:

    s/\\mathsf\{Cat\}\ ^\{\\Delta^\\mathsf\{op\}\}/\\myCustomSimplicialSetCommand/g

When combined with some of the other editing features mentioned above,
this will allow you to clean up your document much more easily.


<a id="org30801ed"></a>

### Github workflows for sanity checks

Although I plan to revisit this section fairly soon, the short version
of this section is that creating a github workflows script allows you
to test whether your project builds on "someone else's machine", which
is an important consideration if you have collaborators.


<a id="org986b62b"></a>

### &hellip;and beyond!

Thanks for making it this far!  I am very aware that this post is
mostly words and not a lot of demonstrations, which I am working on
improving!  Make sure to revisit this post in the upcoming
weeks/months to see what kinds of additions I've made.  Funnily
enough, you can be sure of exactly what I've changed by reading the
git commit logs for the branch where I push my changes :) (`git blame`
is especially useful for that!)  I'm open to suggestions, criticisms
and otherwise any input that you're willing to send my way!


<a id="org2f1965d"></a>

## Emacs config

Here is the aforementioned emacs config:

    ;; use this command for whenever you want emacs to complain loudly on
    ;; errors.  It's usually very useful for debugging config files (such
    ;; as this one!)
    
    ;; (setq debug-on-error t)
    
    ;; Set up package.el to work with MELPA
    (require 'package)
    (add-to-list 'package-archives
                 '("melpa" . "https://melpa.org/packages/"))
    (package-initialize)
    
    ;; run this command whenever you need to update the package list
    
    ;; (package-refresh-contents)
    
    ;; `use-package' is a life-saver.  It makes configuring emacs so much
    ;; easier.
    
    ;; Setup use-package just in case everything isn't already installed
    (unless (package-installed-p 'use-package)
      (package-refresh-contents)
      (package-install 'use-package))
    
    ;; settings about what to do with tabs.  I like a tab that consists of
    ;; 4 actual spaces, but feel free to change it.
    (setq-default tab-width 4)
    (setq-default indent-tabs-mode nil)
    
    ;;; Packages
    
    ;; `magit' is a godsend for using git from emacs.  It extends the
    ;; functionality of git in an intuitive way with more granular control
    ;; and strong integration with the rest of emacs' features.
    (use-package magit
      :ensure t
      :config
      ;; set up ediff so that the helper popup is inside the emacs itself.
      ;; This is just preference and could safely be reverted to the
      ;; default.
      (setq ediff-window-setup-function 'ediff-setup-windows-plain)
      )
    
    ;; package for defining your own snippets.  This lets you quickly
    ;; insert anything you can think of (I used this intensively to just
    ;; whip up tikzcd diagrams, like the lax square as you suggested)
    (use-package yasnippet
      :ensure
      :commands yas-reload-all
      )
    
    ;; package to display what sorts of errors have occurred in the
    ;; project you're working on (emacs has a way to know about
    ;; "projects").  You can learn about what an arbitrary package does by
    ;; running the `describe-package' command.
    (use-package flycheck
      :ensure)
    
    ;; `company' is used for auto-completion capabilities.
    (use-package company)
    
    ;; lsp stands for "language server protocol".  This is the plugin that
    ;; will inform emacs about how a programming language behaves, from
    ;; its syntax and parsing to the actual program semantics (such as
    ;; jumping to definitions etc.).  Even if you don't program, this is
    ;; also very useful when it comes to LaTeX as well (there's an LSP
    ;; called `texlab' for it).
    ;;
    ;; I've left my setup down below, but you should definitely check out
    ;; the page for `use-package' whenever you feel ready to do so and
    ;; change the behavior here.  You can do that by opening the emacs
    ;; info page via `C-h i' and navigating to the `use-package' entry.
    (use-package lsp-mode
      :ensure
      :requires company yasnippet lsp-ui consult
      :commands lsp
      :custom
      (lsp-eldoc-render-all t)
      (lsp-inlay-hint-enable t)
    
      :config
      (add-hook 'lsp-mode-hook 'electric-pair-mode)
      (add-hook 'lsp-mode-hook 'company-mode)
      (add-hook 'lsp-mode-hook 'yas-minor-mode)
      (add-hook 'lsp-mode-hook 'lsp-ui-mode)
      (add-hook 'lsp-mode-hook
                (lambda () (define-key
                            lsp-mode-map
                            (kbd "C-c C-l")
                            lsp-command-map))
                )
      )
    
    ;; the UI elements for `lsp-mode'.  This may be a bit too much
    ;; sometimes, so feel free to just comment it out.
    (use-package lsp-ui
      :requires lsp-mode flycheck
      :commands lsp-ui-mode
      :ensure
      :custom
      (lsp-ui-peek-always-show t)
      (lsp-ui-sideline-show-hover t)
      :config
      (setq lsp-ui-doc-enable t
            lsp-ui-flycheck-enable t
            lsp-ui-peek-enable t
            )
      )
    
    ;; `vertico' is a significant improvement over the usual emacs
    ;; navigation bar, and makes life very convenient.  When coupled with
    ;; `orderless' (included at the very end), it makes searching for
    ;; things in emacs a breeze.
    (use-package vertico :ensure
      :init
      (vertico-mode)
      (vertico-flat-mode)
      )
    
    ;; this to bind the TAB key to cycle section headers in org-mode.  I
    ;; don't really like the default and prefer this to that.
    (keymap-set org-mode-map "<tab>" 'org-cycle)
    
    ;; hooks to add minor modes to the org-mode major mode.  These are
    ;; only here to give you an idea how it works, feel free to remove,
    ;; though I would highly recommend you experiment with both of them.
    (add-hook 'org-mode-hook 'org-indent-mode)
    (add-hook 'org-mode-hook 'auto-fill-mode)
    
    ;; Wrap the lines in org mode so that things are easier to read
    (add-hook 'org-mode-hook 'visual-line-mode)
    
    ;; some convenience modes for when editing elisp files.  I would
    ;; highly recommend `electric-pair-mode' as most of Elisp's syntax
    ;; consists of parentheses.
    (add-hook 'emacs-lisp-mode-hook 'company-mode)
    (add-hook 'emacs-lisp-mode-hook 'electric-pair-local-mode)
    (add-hook 'emacs-lisp-mode-hook #'yas-minor-mode)
    
    ;; Aside from hooks, each mode comes with its own variables that it
    ;; exposes to give you options to customize it.  For example, the
    ;; following variable changes how org renders emphasis characters.
    
    ;; Hide the markers so you just see bold text as BOLD-TEXT and not
    ;; *BOLD-TEXT*
    (setq org-hide-emphasis-markers t)
    
    ;;; LaTeX-related
    
    (require 'tex-site)
    (setq TeX-auto-save t)
    (setq TeX-parse-self t)
    (setq-default TeX-master nil)
    
    (require 'company-auctex)
    (company-auctex-init)
    
    (add-hook 'LaTeX-mode-hook 'visual-line-mode)
    (add-hook 'LaTeX-mode-hook 'LaTeX-math-mode)
    (add-hook 'LaTeX-mode-hook 'turn-on-reftex)
    ;; (add-hook 'LaTeX-mode-hook #'yas-minor-mode)
    (add-hook 'LaTeX-mode-hook 'electric-pair-mode)
    ;; (add-hook 'LaTeX-mode-hook #'lsp-deferred)
    (setq reftex-plug-into-AUCTeX t)
    
    (setq TeX-PDF-mode t)
    (add-hook 'TeX-mode-hook 'TeX-source-correlate-mode)
    ;; (add-hook 'TeX-mode-hook 'auto-fill-mode)
    
    ;; an example configuration for using lualatex while building, and
    ;; running TeX through LaTeXMk.  Configuring packages like this is
    ;; usually presented in the manual for the package, though
    ;; realistically you just google "emacs auctex use latexmk" or
    ;; something of the sort.
    
    ;; (add-hook 'TeX-mode-hook
    ;;           (lambda ()
    ;; 	        (setq TeX-engine 'luatex)
    ;; 	        ))
    
    ;; (add-hook 'TeX-mode-hook
    ;;           (lambda ()
    ;; 	    (setq TeX-command-default 'LaTeXMk)
    ;; 	    ))
    
    
    ;; these help locate the start and end of the current LaTeX
    ;; environment.  The command doesn't necessarily work with 100%
    ;; accuracy, but I suspect that is kinda related to the Turing
    ;; completeness of LaTeX more than anything emacs-related, as the
    ;; "find begin/end" commands for Rust works perfectly.
    (keymap-set LaTeX-mode-map "C-M-[" 'LaTeX-find-matching-begin)
    (keymap-set LaTeX-mode-map "C-M-]" 'LaTeX-find-matching-end)
    
    ;;; Other
    
    ;; set a more well-behaved expand command for convenience.
    (define-key global-map (kbd "M-/") 'hippie-expand)
    
    ; always run a server in the background
    (server-start)
    
    ;; Allow Emacs to access content from clipboard.
    (setq select-enable-clipboard t
          select-enable-primary t)
    
    ;; by default, scrolling is "choppy".  This is only important for
    ;; touchscreen devices, but even then, using emacs without a keyboard
    ;; kinda doesn't make sense.
    (pixel-scroll-precision-mode)
    
    ;; stands for "Finding Files and URLs at Point".  Makes finding files
    ;; easier.
    (ffap-bindings)
    
    ;; orderless for searching out-of-order
    (use-package orderless
      :demand t
      :config
    
      (defun +orderless--consult-suffix ()
        "Regexp which matches the end of string with Consult tofu support."
        (if (boundp 'consult--tofu-regexp)
            (concat consult--tofu-regexp "*\\'")
          "\\'"))
    
      ;; Recognizes the following patterns:
      ;; * .ext (file extension)
      ;; * regexp$ (regexp matching at end)
      (defun +orderless-consult-dispatch (word _index _total)
        (cond
         ;; Ensure that $ works with Consult commands, which add
         ;; disambiguation suffixes
         ((string-suffix-p "$" word)
          `(orderless-regexp . ,(concat (substring word 0 -1) (+orderless--consult-suffix))))
         ;; File extensions
         ((and (or minibuffer-completing-file-name
                   (derived-mode-p 'eshell-mode))
               (string-match-p "\\`\\.." word))
          `(orderless-regexp . ,(concat "\\." (substring word 1) (+orderless--consult-suffix))))))
    
      ;; Define orderless style with initialism by default
      (orderless-define-completion-style +orderless-with-initialism
        (orderless-matching-styles '(orderless-initialism orderless-literal orderless-regexp))
        )
    
      ;; Certain dynamic completion tables (completion-table-dynamic) do not work
      ;; properly with orderless. One can add basic as a fallback.  Basic will only
      ;; be used when orderless fails, which happens only for these special
      ;; tables. Also note that you may want to configure special styles for special
      ;; completion categories, e.g., partial-completion for files.
      (setq completion-styles '(orderless basic)
            completion-category-defaults nil
    ;;; Enable partial-completion for files.
    ;;; Either give orderless precedence or partial-completion.
    ;;; Note that completion-category-overrides is not really an override,
    ;;; but rather prepended to the default completion-styles.
            ;; completion-category-overrides '((file (styles orderless partial-completion)))
            ;; orderless is tried first
            completion-category-overrides
            '((file (styles partial-completion)) ;; partial-completion is tried first
              ;; enable initialism by default for symbols
              (command (styles +orderless-with-initialism))
              (variable (styles +orderless-with-initialism))
              (symbol (styles +orderless-with-initialism)))
            ;; allow escaping space with backslash!
            orderless-component-separator #'orderless-escapable-split-on-space 
            orderless-style-dispatchers
            (list #'+orderless-consult-dispatch
                  #'orderless-kwd-dispatch
                  #'orderless-affix-dispatch)
            )
      )
    
    ;; consult is an improved "live search" plugin.  This configuration is
    ;; lifted from the github page.
    (use-package consult
      ;; Replace bindings. Lazily loaded by `use-package'.
      :bind (;; C-c bindings in `mode-specific-map'
             ("C-c M-x" . consult-mode-command)
             ("C-c h" . consult-history)
             ("C-c k" . consult-kmacro)
             ("C-c m" . consult-man)
             ("C-c i" . consult-info)
             ([remap Info-search] . consult-info)
             ;; C-x bindings in `ctl-x-map'
             ("C-x M-:" . consult-complex-command)     ;; orig. repeat-complex-command
             ("C-x b" . consult-buffer)                ;; orig. switch-to-buffer
             ("C-x 4 b" . consult-buffer-other-window) ;; orig. switch-to-buffer-other-window
             ("C-x 5 b" . consult-buffer-other-frame)  ;; orig. switch-to-buffer-other-frame
             ("C-x t b" . consult-buffer-other-tab)    ;; orig. switch-to-buffer-other-tab
             ("C-x r b" . consult-bookmark)            ;; orig. bookmark-jump
             ("C-x p b" . consult-project-buffer)      ;; orig. project-switch-to-buffer
             ;; Custom M-# bindings for fast register access
             ("M-#" . consult-register-load)
             ("M-'" . consult-register-store)          ;; orig. abbrev-prefix-mark (unrelated)
             ("C-M-#" . consult-register)
             ;; Other custom bindings
             ("M-y" . consult-yank-pop)                ;; orig. yank-pop
             ;; M-g bindings in `goto-map'
             ("M-g e" . consult-compile-error)
             ("M-g r" . consult-grep-match)
             ("M-g f" . consult-flymake)               ;; Alternative: consult-flycheck
             ("M-g g" . consult-goto-line)             ;; orig. goto-line
             ("M-g M-g" . consult-goto-line)           ;; orig. goto-line
             ("M-g o" . consult-outline)               ;; Alternative: consult-org-heading
             ("M-g m" . consult-mark)
             ("M-g k" . consult-global-mark)
             ("M-g i" . consult-imenu)
             ("M-g I" . consult-imenu-multi)
             ;; M-s bindings in `search-map'
             ("M-s d" . consult-find)                  ;; Alternative: consult-fd
             ("M-s c" . consult-locate)
             ("M-s g" . consult-grep)
             ("M-s G" . consult-git-grep)
             ("M-s r" . consult-ripgrep)
             ("M-s l" . consult-line)
             ("M-s L" . consult-line-multi)
             ("M-s k" . consult-keep-lines)
             ("M-s u" . consult-focus-lines)
             ("M-s b" . consult-bookmark)
             ;; Isearch integration
             ("M-s e" . consult-isearch-history)
             :map isearch-mode-map
             ("M-e" . consult-isearch-history)         ;; orig. isearch-edit-string
             ("M-s e" . consult-isearch-history)       ;; orig. isearch-edit-string
             ("M-s l" . consult-line)                  ;; needed by consult-line to detect isearch
             ("M-s L" . consult-line-multi)            ;; needed by consult-line to detect isearch
             ;; Minibuffer history
             :map minibuffer-local-map
             ("M-s" . consult-history)                 ;; orig. next-matching-history-element
             ("M-r" . consult-history))                ;; orig. previous-matching-history-element
    
      ;; The :init configuration is always executed (Not lazy)
      :init
    
      ;; Tweak the register preview for `consult-register-load',
      ;; `consult-register-store' and the built-in commands.  This improves the
      ;; register formatting, adds thin separator lines, register sorting and hides
      ;; the window mode line.
      (advice-add #'register-preview :override #'consult-register-window)
      (setq register-preview-delay 0.5)
    
      ;; Use Consult to select xref locations with preview
      (setq xref-show-xrefs-function #'consult-xref
            xref-show-definitions-function #'consult-xref)
    
      ;; Configure other variables and modes in the :config section,
      ;; after lazily loading the package.
      :config
    
      ;; Optionally configure preview. The default value
      ;; is 'any, such that any key triggers the preview.
      ;; (setq consult-preview-key 'any)
      ;; (setq consult-preview-key "M-.")
      ;; (setq consult-preview-key '("S-<down>" "S-<up>"))
      ;; For some commands and buffer sources it is useful to configure the
      ;; :preview-key on a per-command basis using the `consult-customize' macro.
      (consult-customize
       consult-theme :preview-key '(:debounce 0.2 any)
       consult-ripgrep consult-git-grep consult-grep consult-man
       consult-bookmark consult-recent-file consult-xref
       consult-source-bookmark consult-source-file-register
       consult-source-recent-file consult-source-project-recent-file
       ;; :preview-key "M-."
       :preview-key '(:debounce 0.4 any))
    
      ;; Optionally configure the narrowing key.
      ;; Both < and C-+ work reasonably well.
      (setq consult-narrow-key "<") ;; "C-+"
    
      ;; Optionally make narrowing help available in the minibuffer.
      ;; You may want to use `embark-prefix-help-command' or which-key instead.
      ;; (keymap-set consult-narrow-map (concat consult-narrow-key " ?") #'consult-narrow-help)
    )

