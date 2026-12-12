// Kings Canyon, converted from Apex Legends (r1sdk-partner tools/mapconv/apex_overview.py). The overview
// (resource/overviews/mp_rr_canyonlands_64k_x_64k.txt) and its image come with the map package.
function main()
{
	// The whole overview image, north (+y) up as in Apex: its square is 1024 * scale = 75776 units wide with its
	// centre at (219, 1646) in converted coordinates; the zoom multiplies displayDist (4096) to the half width.
	SetFullscreenMinimapParameters( 9.25, 219, 1646, 90 )
	SetMinimapDisplayDist( 4096 )
}
