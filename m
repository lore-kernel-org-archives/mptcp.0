Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274110;
	b=4aiJdCdy4hKT0Ui2Lo5CVRMCcUrFZusGQKCdQQCvfU8fq0MfdDi6eEwvJ/4YsA2qW3AT
	 eM0QB8bOrhvgG4yynWEZp5xME3JtDF3TUaSD5p6oSs4pxkS7P/LOhKViQgbO2D+5AJses
	 4nL/EQghPlVydIGs2aN9NMM1swBACC76j0I7w4ruv3KdNDLVtRTnImkEEf0XpQSxbcSwi
	 w3zgngG20qBGAFnDUInhGuJ95k/Wq3ZSRNi36Eup6O8L/2Z73PLO40OHaDWwkT/iOXR5f
	 LOYCX9T+/rvm/Vfu2JwkcmJUrJHO7mNRtIBqlu5RGCB+ivoWykUpSgwMacwgXd6jEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274110;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=S+ReVaWQaPUpKP4NsqQkSyD1VWbSsOBWEWaF/xMD2ok=;
	b=nR5+Kq/4DC8kR8tio+diXDR8JXD8bXkfRxdhmfPzlzxJQxc9gQQpRekjVPpeaZ0aRZrq
	 mqq9YUQNaoL48MWm4ZlVVaFn4UlZtROQVx2FtycWVv5vC+VV4GQND4jUbcI/+DfrdGHpX
	 iHq4sNPro098TYfNDSyvJ1z4coZFUhOJa0UC0PQwzN7u/Cym9wGYQtPl+Svg8G2EExI/I
	 Mh2KYhLeCGXHyF9hFqIyiH/FF9ocFOnjYvby3OIrNNnNAiF8EtcnMvyvXP+HUj8JWNvU0
	 wYfuy2AHZF54tAnbi8oJZ5CWexuFFBkMPB3eualX/5XilNpZK/Ly7pfJcky/STN7OPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVdb9pre;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E894606A682;
	Mon, 14 Dec 2026 18:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVdb9pre
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37691F00936;
	Mon, 14 Dec 2026 18:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274110;
	bh=S+ReVaWQaPUpKP4NsqQkSyD1VWbSsOBWEWaF/xMD2ok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kVdb9preEE2eMKUTIotHph11GNlqQpcMaBvMjx83lzrlpAfEd8QKIV9PCEwlZpsT+
	 vsNGa9DmIBfACbiH5FaSfJRSHV28JFeH6yjVKAPxD7J3xB8rnY3y8k/LT73gs3c8bB
	 Stlhk4imkh+lO61A2FNTYnXlmCVH/bgJGOVWPW6x5/34mx9o9VRUERNtYtnpBSXkFT
	 3F32UyTCAPAouT6IXCfgAuvMcSVX6CxhWoNPysulWOF8jfXzgC7nuo75px4YsonJLm
	 9UtA6DQxzo6UlW8asLZh68wgGmzxPgoEYHR389xry0CHNoXOJhJDQ6U2NU5kQyER3I
	 NSrcKIHqtbIaQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:22 +0100
Subject: [PATCH net-next 12/13] mptcp: add mptcp_inq() for SIOCINQ
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-12-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Zqiang <qiang.zhang@linux.dev>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2416; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=BmF00mwoTkRlkDXK5gfZ+SgAtvJgTTgcnIsPSUgfRHc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLG8nvMm6uFf6ulP4vC377rh3tYe+l3O11T4xe8fEl
 Rvag0rVO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbCWcXI8PSov3PxsyeGuUoh
 gZ+nq2pN/XHuzb+du08Zdrg9Zenv9mb4Xzoj3Kcgqevwsl2f36i+juhWmu627XDjP12x5Xe0jl1
 R4gEA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Add mptcp_inq() to compute readable bytes at the MPTCP level using
mptcp_data_avail() (bytes_received - bytes_consumed). It returns 0 during
handshake (TCPF_SYN_SENT/TCPF_SYN_RECV), INT_MAX when avail >= INT_MAX,
otherwise the actual byte count.

Unlike mptcp_inq_hint(), mptcp_inq() does not include the FIN byte.
Switch SIOCINQ from mptcp_inq_hint() to mptcp_inq() so that FIONREAD
only reports the bytes left to read, also after a DATA_FIN, e.g. 0 (not
1) when there is nothing left to read, matching TCP's tcp_ioctl() which
subtracts the FIN byte.

This has been reproduced with a new Packetdrill test, checking SIOCINQ
after the reception of a DATA_FIN, with data still to be read:

  mptcp_inq.pkt:27: runtime error in ioctl call: Bad ioctl optval: expected: 50 actual: 51

Fixes: 644807e3e462 ("mptcp: add SIOCINQ, OUTQ and OUTQNSD ioctls")
Co-developed-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: "mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint" is going to be
sent to -net in a few days. It fixes mptcp_inq_hint(), still used for
TCP_CM_INQ and the rcvbuf autotuning, returning INT_MAX while the data
received in the SYN (TFO) is queued.
---
 net/mptcp/protocol.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a39c296afb30..dcb0371cdf1f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4264,6 +4264,21 @@ static int mptcp_ioctl_outq(const struct mptcp_sock *msk, u64 v)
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
@@ -4277,7 +4292,7 @@ static int mptcp_ioctl(struct sock *sk, int cmd, int *karg)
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

