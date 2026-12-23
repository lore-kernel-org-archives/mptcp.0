Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044070;
	b=22heV3fLyZsQjJM/AvRQTegXvzVC6wDd9K9VxYsY8mS+1mu2eVpJR2DE2H/5314tQ2oN
	 IMWEcC0ZxQrgR9exqIT70ZyE/IYU2hgtXZIj4oD7SObQdD0+gN8YPEtLF4ANuvB3AGSf2
	 0U8SqZwdv7ovtjy1xDR5KpNPyW8jz2MXoc+iKjBgNKB0nU7KQmMbmXIW3q/poji0gVg4M
	 EXjkMkkNYl4YjeKAJ+hXxBKjHHGzAGVhvE/MqEwFV+cX0/JPYIQ0e9J9NjM10P89e0NLp
	 qI99rz6Vhqs8NLgCc7ts5EtcnAk/I6Dtc2gGyel3cAVlx1eiw+aOLOLT+EvtCIBvEMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044070;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3FcNjytys5Om2vECImAE053QBropCGQTpdVn6pYNnyI=;
	b=c3ir8CZ9pXAMmzo6aoMzvSrd1fafVy9sjvvEWJ20y9+K17vMEITHImc7mrx8YAafX+t9
	 35gF/kn3cGOnSeUzMkdIzFPlJBx8ixQ04WKw5iSy2EGw8w43fULQX+Kk8C5Ogoz63aHll
	 FUT4D6gcW1O8vwwR+4vKHou945IoRna3g11PEcbvBaSeM78JgJn5bGAKDvsKMr8WgjJ6z
	 +amPYCML70bnkvffAUSBT50KdGHz2zwcuIKRb1zFzDq2zXU93NYvuvJ1JeFhbWttJWg3w
	 iL/0Kowo62S+eMIoJRsH5ilwAFKIO2DOI5ut/Xlu2DG/7M+UPEXvx89+o37ErJDh1fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbFRdmhx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D6F606A334
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbFRdmhx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9154C1F000D9;
	Wed, 23 Dec 2026 16:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044070;
	bh=3FcNjytys5Om2vECImAE053QBropCGQTpdVn6pYNnyI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jbFRdmhx6qtslGX1o8y8lzeFdN4X++YAQsKWQ0myXhNGsSSi7PwzeaavZNUcwBoz3
	 3fmioueTY7vPBLDXw/bidK0ldgnleipaDKbfKWtjzX1fAW5GFnPYAdDHeSrGJFrna0
	 c8D7Z6FUOhdkg3+UwoR4ikdhcKub2cp5pzSwpOCGMlsbhBTTEvy86cTHwA70nmKe6O
	 kM8G/z5yc1SnmdXEHWY2BmDc5+UzRgGDh8IH9Ijbksa1BAFv69QuaKojRqBMIsBXeo
	 P4ZZTZmt8uEQw4LXz7DGC3gcbxMdPm5Z1v+TZgtS9jl6liADPBDCoWYdHs7OdZpsXL
	 xuZ6KgEZJnLkQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:26 +0100
Subject: [PATCH mptcp-net v2 03/16] tcp: fix torn CC ops when cloning a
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-3-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2280; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=v5TFfZTS4JJATy6ksOmuTeiq17ssOFBGcnWvU6fc630=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f85ICVs6o9J4VdTuZ6dPCHB0WO53j3jAyj/1kl6FX
 PzUC192dZSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExkRwojww7vrZsK3l72DW4W
 /vTl3ruGIxaO9keavnD0TV5Q5cg78RvDP4O8Dz7cqkmH109T3JgoHHAjUKnx7n3N6SXp9+ak+ig
 eYgQA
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

