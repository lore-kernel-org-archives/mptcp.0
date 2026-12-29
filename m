Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584704;
	b=O4hSubvX3IpV1Tf3HvZv+9IF4XkvDVnjw5y+xxMGqw9cADGm7UDUEDzr/ytdCOevHR5F
	 +6n5Uu2HJu3uEANhxouBmT9n5060vsDKF3hjtRSLwJDp8bHSH6Hsj6ev1UnE6b8vDqfhg
	 vcDzbH3g87Yow/w4LVja0hnNxXdPZ7/DRbIJ/wbjSjROjFTghRl+TqKy9jbHjjcyWVzmI
	 7REO1YFymft3TkJmbHR3E4N6UZxOXffZm6Se1h0+DiMA++Gwz8AfmU2krP47HUridzu6S
	 8Ru/zQV5jyo0kroWX+PkPoUbId2xN6a1vEXNC5Y08uU6QvXLXXPt0KHptKAJcxrFyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584704;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BykjkK2sKVVE2B0lGbU42mB58EPQ69jA1b+H6+6o/ro=;
	b=1KrtDBvq2LD9ER/XLO6ZdOcffIx0UL5cWzkSPwYu+PS7HGA3+qdPes++rDDJbkelFKUk
	 EJkisEnwnsp5x6iaZxpuGLP2PApB3P7wBOrEYLJ0ta9yh8RH8odpfT+v41Mrc8c8SSHk3
	 7srTuE5bIMee0TquGcDZnxRSAAT9os7fyWYTO0RwGLADMmp4o+29mqNTFhdjfawwJ03Px
	 egK50tnFzD/vasFnLHJdMZ7gJHEfX87IhqYKpIej1w8YgJaKJZbY4qjpjy9lTbiv4/2WM
	 fDQc7CIXfMjjhno4lxFnk6OxVW2nQEVdCJrpiein/oa27GhyUpALNSPYV/lgAzd3K3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvPD9Kqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C85606A31F;
	Tue, 29 Dec 2026 22:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvPD9Kqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427FD1F000D9;
	Tue, 29 Dec 2026 22:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584704;
	bh=BykjkK2sKVVE2B0lGbU42mB58EPQ69jA1b+H6+6o/ro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WvPD9Kqhmi4P5XSbfLgStVm0VWe4jfQM7EiAwp03oHPhKPFHtJf8cgO+HB+/l5NRH
	 653d436AN/SPRGQKOJHrWZlIqL0wYeu3WBRy4+ogcCdoZ3FvRZ9R/4JEKEMwxSJNTy
	 p1UZIlc4YT0nHiVrMqx+GTfMjdzBOsFJB4qEZyEJENmw7TmzQreqrAnf+mt9QHeIT5
	 ZSCnbLuydFtflhSPLSIzNJN/PMXxuey2+cHyh0/ZvDFVn75O5lbiFqqmwfKTSKkTgn
	 BLvo8eg3IJ9vHCrjx8dOaPta4HA/RbQIQzSzPppQYNLN/2hJtHKaAzt8RlKdYFBqjb
	 RA8ebe95HVWDQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 23:51:06 +0100
Subject: [PATCH net 3/4] tcp: ulp: deny espintcp on a former listener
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
Message-Id: <20261229-net-tcp-ulp-listener-v1-3-ef9578898453@kernel.org>
References: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
In-Reply-To: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Steffen Klassert <steffen.klassert@secunet.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Sabrina Dubroca <sd@queasysnail.net>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3312; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=7M12cn1pu/NmBw7ZPkwW2RgZzECzM0H+sA4kJr+FRSw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNLAvUI37GlWRKcB/btL8xYt3yT4ylMrYx5S/OhD3bu
 bH7yi3+jlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIkEyTMy/Npy7k3+Q6dvyUJ8
 7oHe/Kc+xzycvb414vVvBpuKXcdt4hgZ1rmfNPzVMVm5XSZ03Qk/qcdJCV/415v9d9uX+Fw60O0
 YPwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be shut down at the same time, then get the espintcp ULP, which is
refused with a listener, while it is still being copied.

If this ULP is set before the copy, the kernel crashes when trying to
clone it, as this is not supported. If it is still being initialised,
the new socket gets its context and its destructor, but not its ops:
this context is then freed with this new socket, while the former
listener still uses it.

As done in commit 8cc3aef0cb19 ("tcp: Do not allow buggy transitions
between ehash and lhash2."), deny this transition. It is useless: a
former listener can no longer be connected, nor listen again with such a
ULP. The error is the same as with a listener. The other ULP that cannot
be cloned, tls, was already refused in both cases.

This issue was found by an AI code review agent (Clashiko), while
reviewing the previous commit. It has been reproduced with a debug patch
adding delays before the copy, and at the end of the initialisation, to
widen the race windows:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:0x0
  Call Trace:
   <IRQ>
   inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1204 net/ipv4/inet_connection_sock.c:1276)
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:557)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1750)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2238)
   (...)

Or, in the second case:

  BUG: KFENCE: use-after-free write in strp_stop+0x2b/0x50
  BUG: KFENCE: invalid free in __sk_destruct+0x76/0x670

Note for the backports: this depends on the commit mentioned above, for
unhashed_state. It is not in v5.15 and older versions.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Cc: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Sabrina Dubroca <sd@queasysnail.net>

Note: a former connection can also be seen as a listener for a short
time, when listen() is refused. This is not new, and fixed by "tcp: fix
nasty UAF when listen() fails on a previously connected socket", under
review:
https://lore.kernel.org/20261219162112.25733-1-juanagusnicco@gmail.com

Note: "tcp: ulp: keep zerocopy after a refused ULP" is going to be sent
to net-next later. It fixes __tcp_set_ulp(), disabling the zerocopy with
io_uring even when the ULP is refused: this is not new.
---
 net/ipv4/tcp_ulp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index 8bc0ec5b8a83..3c9f4fefca12 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -144,8 +144,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 	if (sk->sk_socket)
 		clear_bit(SOCK_SUPPORT_ZC, &sk->sk_socket->flags);
 
+	/* a former listener might still be being cloned, without its lock */
 	err = -ENOTCONN;
-	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
+	if (!ulp_ops->clone &&
+	    (sk->sk_state == TCP_LISTEN || icsk->unhashed_state == TCP_LISTEN))
 		goto out_err;
 
 	err = ulp_ops->init(sk);

-- 
2.55.0

