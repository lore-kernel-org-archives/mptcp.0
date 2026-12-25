Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201488;
	b=H3maxGzt/+kb/l2o/cr5cBp2x1H0jjaaD8fpHTS4Tc1UkFTbLL4aPAwL1rJMHflyGlmu
	 XYr7DxQJHfewUDkvMry6E0X6oW6QPv9ko0Tm6vKBkxc9TWozQ0BYlnHnaSJ8zUkb/5YE2
	 RNqHWhv7lyrkiXpPmhSEoInNeG/nmjJkeMEncnwNnWyDnrzeL4JliYpq17jrCweb1cDA4
	 MrxsDrD3b8f9YrWp3/vlNr/cEdvOYXQ5h6DIgz8B2iLZa94u6s26BsxU4ZnkdLX+aJdLj
	 NgkqWrBovAX18PI7/NTFlW9vqpiks4FYe29jNcI5H62BcOs/3UyY1MDQ5GoyWUVgZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201488;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=opzY1Uiu2qqPJYGzZHLVXbnujaUPFd3MxsJ/wmLXM/s=;
	b=UDJBrGSSo8y5MNhAArvFY4NmIQS5NcHpvjnqjtFZ+YQVa4iyzcJa1Do5dv1cklDhkrYH
	 tDEX7kDq+QTMrmlihxF+KxEE46OveEbiFQYgDoFjhuHzW2DgSbO86jM5g+Uamd4vS4Vnz
	 bOtUiR40Ns5pwnjfYpVidojrE25HZN/s1garbkCe6G/uAnzrhrbg6rHpFMy7MG2x6Xums
	 y3QB4Myf2vxzOLqZP++itUP1j3uPRtV0bRwAQeXBfAlLGQJ84UQttv9TIGfFLClzKEFwq
	 75LR9BbmDjviytymjSy+4l4iuuVFRa49u7ZTIpdc+Oxty5P8ps4iWh0yz0b6a3fl98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwnlmlll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0B8606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwnlmlll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6207A1F000D9;
	Fri, 25 Dec 2026 12:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201487;
	bh=opzY1Uiu2qqPJYGzZHLVXbnujaUPFd3MxsJ/wmLXM/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RwnlmlllkyOl/5sor6F/hHB2H0bc3sTDGtAc4dlB19eJ0XnJ4UJwDldhZz4p+LyP2
	 s8rsfUo1eBR7MxM1eNT0q2zTIgPXz0HetTLsW9jIjG2qVOKWegCBUVuWqU+wjDSxdi
	 NrBJExA4DsetxwknYJW/RNfEi8BjFfjd5dvRfVif7n/wkYCR/a93PiI5qWU/b8jKgZ
	 ZJlaKKkCyCFJKMMJRduCruEKe6j99lEtBUJ0eTJcVLTStARZLa2ZTTbgWjQ+FhX5Ek
	 bs9QgQWcz1Iak7WveY0COsTSBGx49YxY+pZ0d+24LXfNGCwosvNkXpVzGVp0Snvtcu
	 ujCBXaJ+OFhTA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:07 +0100
Subject: [PATCH mptcp-net v3 03/19] tcp: ulp: deny espintcp on a former
 listener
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-3-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2682; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=fliTTv2PZepk10qNGz9EnMzbVNP3uo5/hAMLhFbzyDk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EuplFxVd/T7tYD3bhKsMIveTwqdvzj8y98Wh9T5W1
 9+si43v7yhlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZgI+3pGhg7OzqiFU8QaNGKT
 /qVe8dx49K7Ktx7nkKi/Cm+VdA+GtzH8lbfilVr+Xrt75769p7deEYy8Gtirn7Hyr0CMwpaMmPn
 aTAA=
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
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3: new, for an issue spotted by Clashiko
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

