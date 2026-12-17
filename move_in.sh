echo "Moving in."
luggage_path=/Users/mason/Repositories/Personal/luggage
echo "Luggage path is $luggage_path"
cd "$HOME"

for file in .bash_profile .bashrc .bash.d .gitconfig ; do
  [ -L "$file" ] && rm "$file"
  [ -f "$file" ] || [ -d "$file" ] && mv "$file" "$file.bak"
done
pwd
ln -s $luggage_path/bash/bash_profile .bash_profile
ln -s $luggage_path/bash/bashrc .bashrc
ln -s $luggage_path/bash/bash.d .bash.d
ln -s $luggage_path/gitconfig .gitconfig

exec bash --login
