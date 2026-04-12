abbr -a ll 'ls -alF'
abbr -a la 'ls -A'
abbr -a l  'ls -CF'

if test -d ~/.local/share/applications
	for file in ~/.local/share/applications/chrome-*.desktop
		test -f "$file"; or continue

		set -l app_name (
			grep '^Name=' "$file" |
			cut -d= -f2- |
			string lower |
			string replace -a ' ' '-' |
			string replace -a '"' ''
		)

		set -l app_exec (
			grep '^Exec=' "$file" |
			cut -d= -f2- |
			string replace -r ' %U$' '' |
			string replace -r ' %u$' ''
		)

		test -n "$app_name"; or continue
		test -n "$app_exec"; or continue
		abbr --query "$app_name"; and continue

		abbr -a "$app_name" "$app_exec"
	end
end
