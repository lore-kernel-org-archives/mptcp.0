Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483924;
	b=AdfFb0MQh3iNtEcY42xxNUZ4XU+Hvh6rm1CAsAgfOtFJLA77SP63ogNP4bKCT2IdYiEp
	 0jiv3OSKc36qPILLyINNI1DXJX83dddf/nGVa/A4SO+9o0uA9nGmLVUK357Lzy1sQ97St
	 P61zlsenrQUQYiyzkiLNCIhHTIAiOvOHxqpbdDORU1R7iE5idhMtcuXThyqSFheoiYMhN
	 MbGUgAilT8CtOi4kB1DBeRuhi3qxUP/XQsumTraxpqBjWiNi7uD87o8qVbZJF72pRu96d
	 ltF15KSoJFCuawox8Y4LzHIjYNf6sgSommKV4EMDPBIsiS8ZFDJ8xSBsI6Dt9fZBMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483924;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A2tV8M2F3wE5XXs755ND6nrMPc8GCBx49dgFmcjxjMI=;
	b=bSQp0BnN7eeyYiGTHIv+TH9+uMzfujHJnWAgRYNhdNNdJcOJBBC40t+CyeCowS2w7/4F
	 lDABVsYsk5i+maZBKJxIbaLLRX0Nwh9aiyWE3vKuL8Xyr9+5C+w7RjefDcmlMA/4ZakYM
	 sAqwfrVme3NnINQXNQbZ0oQxY3aFAqbsLyeNBFZH7bZpWpFOuQT1+YwxtpVZzaSSYyOzv
	 AqQzwohCAmgNeiSQtcR+MTUUX0W6QZYtJ8cjTtBAU6pRhxC5I0QQBiubtFx7Y4r2SvWDI
	 SfIf8uMkaSuTGLw5dqNGmz8CiI5fxDACIRir9rvtpyBeFo8jrjQsAJWkPHGu5kO4+pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RINW+uJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4C1606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 18:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RINW+uJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70D291F000DC;
	Mon, 28 Dec 2026 18:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483923;
	bh=A2tV8M2F3wE5XXs755ND6nrMPc8GCBx49dgFmcjxjMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RINW+uJpuWxpRmrteIy069iWl1+mddT1CHvLQZ4AEbHlIS2oISjjJqmmwFTX/n5/G
	 iUqNf442RsIOioO3Q03qaVGrj398sCmns/dNNDP0dzIGU3sc0fqBoP18k7ROuZT1AC
	 xs5Cw4tj0P2AYEOPo9OPXPWiU9QCDsEWLKF5LESMIwFWwzS+Dzhu00drOQzAIdB+I+
	 P93xcSLt74act9tKxDiCs/LFtd1PVxkUD6WJ5e7F5SOQaSxpZi7xiSj2G9HwStb0gr
	 +2QxY75qfmytn9VR2ROU7qfk5TcCQ0vARkxmym8hqEv3ufi/g9JkEzNpBoah3Wq9zE
	 SLEx+e6UCCZFQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 19:51:52 +0100
Subject: [PATCH mptcp-net 2/4] mptcp: csum: update the send head after a
 rtx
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
Message-Id: <20261228-mptcp-rcv-small-skbs-v1-2-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2470; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Gx3/TfVGp+ACjb7iXiLcWIxTGymbNUPGsqfxkdtbevk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKN1p/17XA9ZadUMo11tdetuATm81tWJu06pn1Q/LPDP
 bXcAFuXjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIl42DMydAVwzxfN6mYpKG6R
 OJ8yhW9WD9erUxuZLqTErdILfF+7iuF/sHzLnxdKne/eJ1+9azU98Jkb/3M59gmfVxZe/fNkUsc
 JBgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With checksums, an MPTCP-level retransmission resends a whole fragment,
including the data that has not been sent yet. Then snd_nxt is updated,
but not the send head: it still points to this fragment, while there is
nothing left to send in it.

The next push fixes that, but the peer can ack everything before, e.g.
if a subflow is stuck with a full send buffer, and the retransmission
has been done on a backup one. There is then a warning, and the acked
data is not freed, so the application might not be able to send more:

  WARNING: net/mptcp/protocol.c:1245 at __mptcp_clean_una+0x83c/0x11a0, CPU#2: packetdrill/326
  RIP: 0010:__mptcp_clean_una (net/mptcp/protocol.c:1245 (discriminator 2))
  Call Trace:
   <TASK>
   ack_update_msk (net/mptcp/options.c:1193)
   mptcp_incoming_options (net/mptcp/options.c:1364)
   tcp_data_queue (net/ipv4/tcp_input.c:5720 (discriminator 2))
   tcp_rcv_established (net/ipv4/tcp_input.c:6988)
   tcp_v4_do_rcv (net/ipv4/tcp_ipv4.c:1913)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2320)
   [...]

This issue has been found by Sashiko, an AI code review agent, and
reproduced with a new Packetdrill test.

Note for the backports: before commit 96d846e3e2a7 ("mptcp: let the
retrans scheduler do its job"), in v7.3, snd_nxt was updated once, after
the loop on the subflows: the new lines can be added just after that.

Fixes: d1918b36edca ("mptcp: fix retransmission loop when csum is enabled")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Notes:
 - This is a lot easier to trigger with the last patch of this series,
   which adds new data to the fragments already sent.
 - Sashiko: after such retransmission, a pending DATA_FIN is only sent
   at the next timeout. This is not new, and it is only a delay.
---
 net/mptcp/protocol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index d449ff02a7dc..9dbf5b0d0678 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3238,6 +3238,9 @@ static void __mptcp_retrans(struct sock *sk)
 		sent_seq = dfrag->already_sent + dfrag->data_seq;
 		if (after64(sent_seq, msk->snd_nxt))
 			WRITE_ONCE(msk->snd_nxt, sent_seq);
+		if (dfrag == msk->first_pending &&
+		    dfrag->already_sent == dfrag->data_len)
+			msk->first_pending = mptcp_send_next(sk);
 
 		/* Attempt the next fragment only if the current one is
 		 * completely retransmitted.

-- 
2.55.0

