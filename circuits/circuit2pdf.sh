#!/bin/sh

ps2pdf $1.ps
pdfcrop $1.pdf $1.pdf
