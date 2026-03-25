#!/usr/bin/env bash

source $HOME/.rvm/scripts/rvm

rvm use ruby-head &&\
rvm gemset use jekyll-github

bundle exec jekyll serve --livereload 
