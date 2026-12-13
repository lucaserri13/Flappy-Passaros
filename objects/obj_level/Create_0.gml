#region Musica

	// Se não estiver tocando música
	if not (audio_is_playing(snd_music01) or audio_is_playing(snd_music02))
	{
		// Variável para música e offset
		var _musica = choose(snd_music01, snd_music02);
		var _offset = 0;
		// Aplicando offset
		if (_musica = snd_music01) _offset = 0.63
		else _offset = 1.40
		
		audio_sound_pitch(snd_music01, global.pitch);
		audio_sound_pitch(snd_music02, global.pitch);
		
		// Tocando música
		audio_play_sound(_musica, 1, 0, 1, _offset);
	}
	
#endregion