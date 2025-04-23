
fix-links-%:
	# Rename files so they're all unique
	for f in $*/*.md; do git mv $$f $*/$*_$$(basename $$f); done;
	# Fix links after the above rename
	sed "s/(\(\d\d_\)/$${b}_\\1/g" -i $$(git ls-files $${b}/*.md)
	# Fix links for GitHub wiki byy removing .md suffix
	sed 's/\.md)/)/g' -i $$(git ls-files '*.md')
