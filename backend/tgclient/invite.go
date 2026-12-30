package tgclient

import "MagicKernel/backend/auth"

func ParseInviteHash(link string) (string, error) {
	return auth.ParseInviteHash(link)
}
