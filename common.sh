base_dir=$PWD
files_dir=../files # relative to $base_dir
list_txt=$(
  cd "$files_dir"
  pwd
)/list.txt

cd $files_dir
