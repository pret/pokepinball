; pitch
	const_def 1
	const C_ ; 1
	const C# ; 2
	const D_ ; 3
	const D# ; 4
	const E_ ; 5
	const F_ ; 6
	const F# ; 7
	const G_ ; 8
	const G# ; 9
	const A_ ; a
	const A# ; b
	const B_ ; c

; channels
DEF NUM_MUSIC_CHANS EQU 4 ; wChannel1 - wChannel4
DEF NUM_SFX_CHANS   EQU 4 ; wChannel5 - wChannel8
DEF NUM_CHANNELS    EQU NUM_MUSIC_CHANS + NUM_SFX_CHANS

; channel_struct members (see wram.asm)
rsreset
DEF CHANNEL_MUSIC_ID                    rw ; $00
DEF CHANNEL_FLAGS1                      rb ; $02
DEF CHANNEL_FLAGS2                      rb ; $03
DEF CHANNEL_FLAGS3                      rb ; $04
DEF CHANNEL_MUSIC_ADDRESS               rw ; $05
DEF CHANNEL_LAST_MUSIC_ADDRESS          rw ; $07
rsset _RS + 2
DEF CHANNEL_NOTE_FLAGS                  rb ; $0b
DEF CHANNEL_CONDITION                   rb ; $0c
DEF CHANNEL_DUTY_CYCLE                  rb ; $0d
DEF CHANNEL_VOLUME_ENVELOPE             rb ; $0e
DEF CHANNEL_FREQUENCY                   rw ; $0f
DEF CHANNEL_PITCH                       rb ; $11
DEF CHANNEL_OCTAVE                      rb ; $12
DEF CHANNEL_TRANSPOSITION               rb ; $13
DEF CHANNEL_NOTE_DURATION               rb ; $14
DEF CHANNEL_NOTE_DURATION_MODIFIER      rb ; $15
DEF CHANNEL_LOOP_COUNT                  rb ; $16
DEF CHANNEL_TEMPO                       rw ; $17
DEF CHANNEL_TRACKS                      rb ; $19
DEF CHANNEL_DUTY_CYCLE_PATTERN          rb ; $1a
DEF CHANNEL_VIBRATO_DELAY_COUNT         rb ; $1b
DEF CHANNEL_VIBRATO_DELAY               rb ; $1c
DEF CHANNEL_VIBRATO_EXTENT              rb ; $1d
DEF CHANNEL_VIBRATO_RATE                rb ; $1e
DEF CHANNEL_PITCH_SLIDE_TARGET          rw ; $1f
DEF CHANNEL_PITCH_SLIDE_AMOUNT          rb ; $21
DEF CHANNEL_PITCH_SLIDE_AMOUNT_FRACTION rb ; $22
DEF CHANNEL_FIELD23                     rb ; $23
DEF CHANNEL_NOTE_CUTOFF_DELAY_COUNT     rb ; $24
DEF CHANNEL_NOTE_CUTOFF_DELAY           rb ; $25
DEF CHANNEL_PITCH_OFFSET                rw ; $26
DEF CHANNEL_NOTE_LENGTH                 rb ; $28
rsset _RS + 9
DEF CHANNEL_STRUCT_LENGTH EQU _RS ; $32

; Flags1
	const_def
	const SOUND_CHANNEL_ON ; 0
	const SOUND_SUBROUTINE ; 1
	const SOUND_LOOPING    ; 2
	const SOUND_SFX        ; 3
	const SOUND_NOISE      ; 4
	const SOUND_CRY        ; 5

; Flags2
	const_def
	const SOUND_VIBRATO      ; 0
	const SOUND_PITCH_SLIDE  ; 1
	const SOUND_DUTY_LOOP    ; 2
	const SOUND_UNKN_0B      ; 3
	const SOUND_PITCH_OFFSET ; 4
	const SOUND_UNKN_0D      ; 5
	const SOUND_UNKN_0E      ; 6
	const SOUND_UNKN_0F      ; 7

; Flags3
	const_def
	const SOUND_VIBRATO_DIR     ; 0
	const SOUND_PITCH_SLIDE_DIR ; 1

; NoteFlags
	const_def
	const NOTE_DUTY_OVERRIDE    ; 0
	const NOTE_FREQ_OVERRIDE    ; 1
	const NOTE_ENV_OVERRIDE     ; 2
	const NOTE_PITCH_SWEEP      ; 3
	const NOTE_NOISE_SAMPLING   ; 4
	const NOTE_REST             ; 5
	const NOTE_VIBRATO_OVERRIDE ; 6

; wMusicFade
DEF MUSIC_FADE_IN_F EQU 7
