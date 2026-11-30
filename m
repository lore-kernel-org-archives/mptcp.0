Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008981;
	b=K03p+dljdW3XtrzS3Wz4GjnY0IKAykk9+LAmuiJfTEqNjpGEWABpvQ842bTwKUebJLq/
	 t6TdWEvmyaHviUb7oudaySkMXrsg4NSwsyqWCz8z4IrTaCz3+xqwV+/lEAIvXR3QSJwoB
	 MXRVu1riCGhgAsJsztLjNZGIKtErl+hryKO+ntkty7mlHYkqC86UymA4RriWipH5hdUxa
	 PnK+899Qd6ItMP+XTJ+O7gp0sglZ8nVJdfs+oCyJ19LgbJ/PjkGL56aYKPENn72CSoksE
	 Uep0Vs1X+/hV2so7H3Eg1S0G6wKE8FPN/zO8Qfv0yIo0Rsu866Y0N/8X7NIjgJ0UNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008981;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WFUVKCPCy8r8ZMWKoJQad0Z89Qii0jAFX02HmFThVNU=;
	b=C95ezzzH0Y9P5o3nnA6cwMMa42Xqgt5CH1vdpgINX5YQTBi6lxn5E2L8B5mR1S26O1gi
	 ymmXuTTmJsEk/7u0K1q8SnK65JC+1zQNI+qBNngmpUO1JJF161iUgaC5wVNTjYWZVnfUp
	 EI1OuKcpzpO8atbuMT0SabvSeEbDT3IkbQWVa6P2pUuSH0GZtcoy4TAAuNow3hlFnxNFW
	 cGhrmFOHoZyQNsXOlkL4HqbCf5cQV9VFt8hmgp+Ijd08+zoJOu74yUk5HjNypDX5ZhGMv
	 B41liCfKrJoVUONHzEx0M9Hj80xgMLTVqlgydGW0qcqbORiQhZC0uwZ2l/dc3d6jpSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk7ksYyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C94606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk7ksYyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF361F0089F
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008980;
	bh=WFUVKCPCy8r8ZMWKoJQad0Z89Qii0jAFX02HmFThVNU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Qk7ksYyHejtvzhSV05urRBMJ+nRTEVeWS77jOSUiKADh7t8iwhchV65mi444n7iUD
	 KFEbyeMOveZ/BqtxDVHftQdXlwaQcIiGZbyBUm8Oy21DMHolcckMptiYkqljs67wpS
	 0qXsEWUPdMua2lRprO228KkLFB3IWoePssT9QKbfhrEaDTkuQIneMCqUYNqwTSyVcG
	 L+CmkXiDYcSejsK0mYsnKdRzyFbo6A+opxW+elWLESZuRARk11fP8jyMIfOYtdJzEp
	 moK+4XzUzPXkZBsRwbwUwqcALo4VlnD6AIjCTaAgZdYZtfG4lOmY0YaV6N4XOeouIz
	 HOM0sWkmr3DhA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v5 4/4] mptcp: add mptcp_inq() for SIOCINQ
Date: Mon, 30 Nov 2026 11:22:49 +0800
Message-ID: <807b1caf492ea6f7763e32caf94a83368af248b8.1796008859.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796008859.git.tanggeliang@kylinos.cn>
References: <cover.1796008859.git.tanggeliang@kylinos.cn>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

Add mptcp_inq() to compute readable bytes at the MPTCP level using
mptcp_data_avail() (bytes_received - bytes_consumed). It returns 0 during
handshake (TCPF_SYN_SENT/TCPF_SYN_RECV), INT_MAX when avail >= INT_MAX,
otherwise the actual byte count.

Unlike mptcp_inq_hint(), mptcp_inq() does not include the FIN byte. Switch
SIOCINQ from mptcp_inq_hint() to mptcp_inq() so that FIONREAD reports N
(not N+1) when N bytes are unread with DATA_FIN pending, matching TCP's
tcp_ioctl() which subtracts the FIN byte.

Fixes: 644807e3e462 ("mptcp: add SIOCINQ, OUTQ and OUTQNSD ioctls")
Co-developed-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index ea71a429a42b..048e5636bc61 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4580,6 +4580,21 @@ static int mptcp_ioctl_outq(const struct mptcp_sock *msk, u64 v)
 	return (int)delta;
 }
 
+static int mptcp_inq(struct sock *sk)
+{
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+	u64 avail;
+
+	if ((1 << sk->sk_state) & (TCPF_SYN_SENT | TCPF_SYN_RECV))
+		return 0;
+
+	avail = mptcp_data_avail(msk);
+	if (avail >= INT_MAX)
+		return INT_MAX;
+
+	return (unsigned int)avail;
+}
+
 static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
@@ -4593,7 +4608,7 @@ static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
 		lock_sock(sk);
 		if (mptcp_move_skbs(sk))
 			mptcp_cleanup_rbuf(msk, 0);
-		*karg = mptcp_inq_hint(sk);
+		*karg = mptcp_inq(sk);
 		release_sock(sk);
 		break;
 	case SIOCOUTQ:
-- 
2.55.0

