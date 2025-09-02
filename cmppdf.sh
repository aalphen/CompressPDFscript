!/bin/bash
# this script compress/convert all documents with a pdf extension in the current folder into a ebook format thus 
# shrinking their seize significantly.
# After the compress/convert the document is renamed into originalname_compressed.pdf
#
# written by Albert van Alphen (albert.vanalphen@gmail.com) August 17th 2025

# use -x as the first argument to do cli debugging
[ "$1" = "-x" ] && set -xe && shift 1

#checking if ps2pdf is installed
[ -z $(which ps2pdf) ] && echo "ps2pdf is not found on your system, install it first (e.g. sudo apt install ghostscript)" && exit 1

# making sure the array is clean and empty
shopt -s nullglob

# filling the array with documents with a pdf extension
my_array=(*.pdf)
# setting the number of elements in the array
TOTAL=${#my_array[@]}
while [ ${TELLER:=0} -lt $TOTAL ]
do
  FILE="${my_array[$TELLER]}"
  # we check if the file is truly a pdf document
  [ $(file --mime-type "$FILE"|cut -d: -f2) != "application/pdf" ] && echo "$FILE skipped, was not a PDF" && let TELLER=$TELLER+1 && continue
  echo "compressing/converting $FILE into "${FILE%.*}_compressed.pdf""
  # starting the compress/convert and rename the result
  ps2pdf -dPDFSETTINGS=/ebook "${FILE}" "${FILE%.*}_compressed.pdf"
  let TELLER=$TELLER+1
done

# showing the result
[ $TOTAL -eq 0 ] && echo "no pdf documents found to compress/convert" || echo "$TOTAL file(s) compressed/converted"
