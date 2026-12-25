Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201488;
	b=FByU4euvEEU/Gm/RX5bfjkhGctraS3HXotLPWkh72eAk0I23FKwdn3Vr080wVt103cod
	 m5C6GDjTVjOLSzFY2pdUN6Xmf3ZhlV2QyimQ1JuDarTcR3G/gwTznTPs8sp8YsbVv/Vwz
	 50NzYyMe4Zt1I3nfuhIBFmnaG+Jf0JDTbujVotEBhywhoR2++QRaUzZ5ndWfrTnV0FMKx
	 oaINnuoJjMqyn2rJ+iCX0AJUrbLvqbXwIXeKBC1YRF+O/1r3I0JHGdZzj9DRkgE/BTNrx
	 wy87s4Qwxn+1cwdDAm6XdedW5h6SfLztw7lzirzzL3SuiZwWThlaTg7htGo98KJI8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201488;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3FcNjytys5Om2vECImAE053QBropCGQTpdVn6pYNnyI=;
	b=o7cO8Hi7GqiXsGFlv+pW/cMC300XPPiDLqnwkWOzceyXDMT0U7EPOXm1oeVIzHr99y02
	 AcYq/ZP4M6DeuP8kRTsFappjpGCVjF1tU7FtmkdMobXudUvcyXzEUPvWSCyNHZK4E9LfU
	 gQIKHTmbhSHvVQVmrE48aHHOJnoqjHZIQ+Eulv7vWdrTczG00zSjp+NMQk2zZwsYMZtOb
	 SjWINa5pgWijMC7L2dfz8P+y92khE/BWoUj0oN99Ywb4LWHQ77+qtYfFriclkBrsRJUls
	 gy1GlwpDyfADsUn8hqYAkeX3ZQ+4lIv9gShvsJUROmVH4VRdU29KNlH8MASavs85VzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmGbWyx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2B2606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmGbWyx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340811F000E7;
	Fri, 25 Dec 2026 12:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201488;
	bh=3FcNjytys5Om2vECImAE053QBropCGQTpdVn6pYNnyI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HmGbWyx++mJ41KsEYf0sIKbRUolFW+BqJEpTreQ5lhA2Jp/AxZfEn2RAu2q/iUvMS
	 J0mUy9Ga6GSZZfClcTaRdDQF03O1tFiOw8+rBdJQP8S1jluHjiFITM+N2DoievS7et
	 6rg6BvjAOfcKMyLVTYqGQM4SLtzwyJAxSYcBlq7jC1JtWNXa7p6Nj688M5QLWQIehL
	 EguLyAY81L43shX6kb+UAcQ4JLzKp4cuYn/T1klP8PCdE5wk5wDDm+hhOurQbpZahP
	 TOu6oh76PcvF6mtpyrlo7GncWJX2Rpf3a31hpX/vEozw42ec+gZ/WDx/wiM0aZOIWZ
	 0a8wThos6IZ3w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:08 +0100
Subject: [PATCH mptcp-net v3 04/19] tcp: fix torn CC ops when cloning a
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-4-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2280; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=v5TFfZTS4JJATy6ksOmuTeiq17ssOFBGcnWvU6fc630=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EhqmLfPrkfxsMHVzeuYphYU1K6ZW9D2+d8nzbtusr
 JspPzhKOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACby7ivD//DIzFUOTO0Lu6+1
 eFz+PK1+B0v503OTTi/Qt9143OCfSQQjw5ff+gFvVt4O4GgvnPvOvkFz7d7X5edDhOvS3KxlDI/
 P5QcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

As mentioned in the previous commit, a listener is cloned without its
lock. Its congestion control can then be changed during the copy: the
new socket can get one half of the pointer to the previous ops, and the
other half from the new one. The kernel then crashes when using it.

The ops from the kernel image and its modules usually have the same
upper half: this should only happen when switching from or to a BPF one,
allocated dynamically.

To fix this, read this pointer from the listener again, in one go.

This issue has been found by an AI code review agent (Clashiko), while
reviewing the previous commit, and confirmed with a debug patch
registering a congestion control allocated dynamically, as with BPF. A
listener was switching between it and Reno in a loop, while clients were
connecting to it:

  BUG: unable to handle page fault for address: ffffffff02992af0
  Oops: Oops: 0000 [#1] SMP NOPTI
  RIP: 0010:tcp_ca_openreq_child (include/linux/bpf.h:2497 net/ipv4/tcp_minisocks.c:524)
  Call Trace:
   <IRQ>
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1781)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2228)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207 (discriminator 2))
   (...)

Note for the backports: same conflict as with the previous commit.

Fixes: 0baf26b0fcd7 ("bpf: tcp: Support tcp_congestion_ops in bpf")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new, for an issue spotted by Clashiko
---
 net/ipv4/inet_connection_sock.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index d4185f561d3b..07bc242c8833 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1267,6 +1267,9 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 	newicsk->unhashed_state = 0;
 	inet_sk_set_state(newsk, TCP_SYN_RECV);
 
+	/* the CC of the listener might have been changed during the copy */
+	newicsk->icsk_ca_ops = READ_ONCE(inet_csk(sk)->icsk_ca_ops);
+
 	/* a closing listener might have cleared its ops during the copy */
 	if (newicsk->icsk_ulp_ops)
 		newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);

-- 
2.55.0

