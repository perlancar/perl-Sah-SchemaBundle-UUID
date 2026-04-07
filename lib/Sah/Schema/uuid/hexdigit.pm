package Sah::Schema::uuid::hexdigit;

use strict;

# AUTHORITY
# DATE
# DIST
# VERSION

our $schema = [str => {
    summary => "UUID/GUID in the form of hexdigit sequence",
    match => qr/\A[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}\Z/i,
    'prefilters' => [
        'UUID::normalize_hexdigit_uuid',
    ],
    examples => [
        {value=>{}, valid=>0, summary=>'Not a string'},
        {value=>'', valid=>0, summary=>'Empty string'},
        {value=>'dad2787e-4c84-4aac-917f-caf9a822b0e9', valid=>1},
        {value=>'DAD2787e-4c844aac917fcaf9a822b0e9', valid=>1, validated_value=>'dad2787e-4c84-4aac-917f-caf9a822b0e9'},
        {value=>'dad2787e-4c84-4aac-917f-caf9a822b0e', valid=>0, 'Too short'},
        {value=>'dad2787e-4c84-4aac-917f-caf9a822b0e91', valid=>0, 'Too long'},
        {value=>'dad2787e-4c84-4aac-917f-caf9a822b0eg', valid=>0, 'Invalid digit'},
    ],
}];

1;

# ABSTRACT:
