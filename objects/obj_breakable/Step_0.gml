if (broken)
{
    if (image_index >= image_number - 1)
    {
  audio_play_sound(S_quebro, 1, false);

      instance_destroy();
    }
}