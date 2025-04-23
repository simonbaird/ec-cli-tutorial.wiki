
fix-links-%:
	# Rename files so they're all unique
	for f in $*/*.md; do git mv $$f $*/$*_$$(basename $$f); done;
	# Fix links after the above rename
	sed 's/(\([0-9][0-9]\)_/($*_\1_/g' -i $$(git ls-files $*/*.md)
	# Fix links for GitHub wiki byy removing .md suffix
	sed 's/\.md)/)/g' -i $$(git ls-files '$*/*.md')
