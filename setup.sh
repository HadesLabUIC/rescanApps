#!/bin/bash

for dir in $(echo */);
do
	echo "$dir";
	sudo chown -R www-data:www-data "$dir""web/"
done
