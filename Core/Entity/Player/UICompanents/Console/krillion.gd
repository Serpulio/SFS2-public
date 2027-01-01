extends TextureRect
const KRILL_BLUE = preload("uid://dtqml7orx60kk")
const KRILL_DEVELOPER = preload("uid://boaknaehi2jeq")
const KRILL_ERROR = preload("uid://vp2tsjwux0np")
const KRILL_REMASTER = preload("uid://bptnxpgwktbwa")
const KRILL_SUCCESSFUL = preload("uid://bpj0y3s2n3etj")
const KRILL_WARNING = preload("uid://djl2rkea7e48q")
const KRILL_INFO = preload("uid://dm3jf8qs2rnuh")
func set_krill_prown(input_prown: Krill.Prown) -> void:
	match input_prown:
		Krill.Prown.DEFAULT:
			texture = KRILL_REMASTER
		Krill.Prown.BLUE:
			texture = KRILL_BLUE
		Krill.Prown.DEVELOPER:
			texture = KRILL_DEVELOPER
		Krill.Prown.ERROR:
			texture = KRILL_ERROR
		Krill.Prown.SUCCESS:
			texture = KRILL_SUCCESSFUL
		Krill.Prown.WARNING:
			texture = KRILL_WARNING
		Krill.Prown.INFO:
			texture = KRILL_INFO
		_:
			texture = KRILL_REMASTER
	#yo i ma so smatr lmfao
