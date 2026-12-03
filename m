Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316514;
	b=DoQk/Wod8LUoqT0ieS0TTVi5+tNszDRCJodpO7sOk1uTujhWVMoP43r4xdF2ZX2cOi0y
	 8Ads8sI92kFXHOrzGdORIGEFT0+mM9uX+svbFM8d+pNNpu5cToO/0Nx6bPm1pau6Q9lZU
	 fDIIBVjWvCllTkFjqI7Pawmz3QKqwNjYjNYT4wVJcgyWBQwtiYhG3ihhGhspKms7GFINu
	 rOD0GpR678nsBWzrTHH2Hrk3d+dsrOICK9VGIIOfch+4P/73CAAzHfZYMGhJkMJ8yUPGu
	 +2mDXsp3q4qBUlxuew3miQL33ZJw3Vt2j0dCWfZ/hbFzizS6bRStSxno+65dzzbBg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316514;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XwWe356afa7OxcrdZIs/idjwW1uGN6Z/RvQP0nWwR8I=;
	b=TLRXCm5u01kOvwhFD+tziPNC+HAzTTSMuhjvwaIAR/sjgvrZ2K65OOp4YEfLb+gg1DFW
	 7gRew5u/VtPQ2uMkU58GusVWLXJ0NUhS81NIkM8PUWfbsufPifhpq5PC1lnWTzvdjHVbe
	 F5HT/4y3rvDiOBIurd3plPc/2RdORzOnn2f4lZ/9pbEnvoQ+O427fgqF9MEECiWA5hZSQ
	 5ogX/MLjlIhZNff8cK9+T3gZ+6v81zLeD85k7vwkt9siuPWZ4RILscOSRpOrSfbyKdFze
	 V8kYGqcdzp+ISLBFaTCWakrdHgMx+r5nIajuf3VFnfuGr+BOibocl7E7Nr93JmXh3+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu9j5tM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83649606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 16:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xu9j5tM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC921F000C1;
	Thu,  3 Dec 2026 16:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316514;
	bh=XwWe356afa7OxcrdZIs/idjwW1uGN6Z/RvQP0nWwR8I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xu9j5tM7vPcBIwOAYchR1kS83/UOCNdzS3C4+4eQOvyZ6wPKOfIOeyxOggoXSVqo4
	 uPkaPck+v/iwKQiwbUHmgvEE3U2WncSfaEssA5ImVnh0Sy4v6bJ/fZ9XkjC1FGyj+t
	 O4qLfA5EEgkK1Rhv/juT4aUGBwBQBJfkTUrP6g2QXyXcb7mAbi66D71TvpOGVRRN/K
	 LqymR1q57oD9ydaD9dmiHIEBWdR++/2bebypmHaPVEmXKxM8Qdoir/uXFNnecAOceS
	 YbixuoXUw39wU19PuJuHPL34meFj1lqgeM1EWeqqYC15DUUXeNEcZ8KFt/ERNArHtW
	 60ITEk6yO6isg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 03 Dec 2026 17:48:20 +0100
Subject: [PATCH mptcp-next mptcp-net v7 6/6] mptcp: count the DATA_FIN in
 mptcp_inq_hint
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
Message-Id: <20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
In-Reply-To: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2254; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=GKXmgxVF4WqGrh/3Yq0rSe8xZQ51Xij7WkVMkUS9spI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF50alyD/Q0L/X1Zz0i/HYk9OJPR9Vb8uaF6YsXflk0
 82pgZP3dpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExk2w2G/xnPHB8nKDR0f/jy
 tpzpjN80tQMC2/Lbgu7o2ar+O3Ne7TUjQxP/fRtDB669PTOmRNxszf/y5HV4ra7RxcJjshF9ayZ
 msgMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Since mptcp_inq_hint() uses mptcp_data_avail(), it no longer counts the
DATA_FIN while data are still queued. With TCP, the FIN is counted in
the TCP_CM_INQ hint until it is read.

Add the FIN byte (+1) when SOCK_DONE is set, or when not in fallback and
mptcp_rcv_data_fin_in_seq() reports ack_seq caught up; the fallback path
is excluded since subflow_sched_work_if_closed() sets rcv_data_fin on
any subflow close (including RST), which would count a spurious FIN
byte.

This has been reproduced with new Packetdrill tests, checking TCP_CM_INQ
while data are queued with a DATA_FIN, or with a FIN after a fallback to
TCP:

  mptcp_inq_hint.pkt:37: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50
  fallback_fin.pkt:19: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50

Co-developed-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: without the TFO fix, now a separate patch for -net, and commit msg:
    Packetdrill reproducers
---
 net/mptcp/protocol.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 1d330c5d09f4..e0e6266e11c8 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2487,22 +2487,17 @@ static bool mptcp_move_skbs(struct sock *sk)
 static unsigned int mptcp_inq_hint(const struct sock *sk)
 {
 	const struct mptcp_sock *msk = mptcp_sk(sk);
-	const struct sk_buff *skb;
+	u64 hint_val = mptcp_data_avail(msk);
 
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = mptcp_data_avail(msk);
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (!__mptcp_check_fallback(msk) &&
+	     mptcp_rcv_data_fin_in_seq(sk, NULL)))
+		hint_val += 1;
 
-		return (unsigned int)hint_val;
-	}
-
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
-
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,

-- 
2.55.0

