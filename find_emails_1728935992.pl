#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach john.doe+newsletter\@gmail.com.";

# Регулярное выражение для поиска email
my @emails = $text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g;

# Вывод найденных email
print "Found emails:\n";
foreach my $email (@emails) {
    print " - $email\n";
}
