Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316511;
	b=wudy/12aiStoyjszbniCEstIYQKOhGxnRm3KQJs6uINwTh6Mwdftg298qRSrQ+ttwdfg
	 KwlnTsDelFTJwSWq4SM9ZqHjB3zKGnhw9ax64rXbqP+F0Nns8JSv2LPATwMyyZxLCA40c
	 esXM0DflWcezTxN+tHYiMSbGId4P5nkIs2Q0YTjMnGyfreATPnThRXixVeHz1i0VCkJqK
	 m7xCcTzDajECiIJ9ceNSMSvAOL3zIhWtRylPCv205E6NlrZhaw0s7wayqhogUWpK6cRzS
	 5FCF1WeBZt8VV0M1IJXkS3unT4C20DxC7GL4xt8IT9y1wnCrOR4Is61ryAREOU0i33g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316511;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W9RtRP+tX3Wvpfsw1FihCa3WIYmzhQq4tm7NEg72Z1c=;
	b=DKzkvawpiCTBfSJ0hOhT3KLzfPCWxE66RaCwgD0B+iSo7oVodppaXYi5w1FHMfo5gAM0
	 vc8KNT6AkRlpyPHPPqwuq20VYJSgguRKZhqQKgY9L0IEXN705GBEaClJXHuvfznDM3SGM
	 PLTag3ldDrgzXZSygbaA7ajT0tRXf/tbg9aXb20kY7+A+HxGUxK27aKNIHcw1l9gBidOq
	 g1z+3eNYVXHWfXwIouqMfh6NO1RBSebmlf1GRgrjjzCF6ofTvuNbr+HhkQ93FRhSEP2Vl
	 ybTT9nzE8wtXpkXVBXKvL4jWjspDFqc6gO5MPWu8WzBj4PbK6Vp+j0n8NCmi6GYeIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fPZ1/wKK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454CC606A33A
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 16:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPZ1/wKK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868151F000C1;
	Thu,  3 Dec 2026 16:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316511;
	bh=W9RtRP+tX3Wvpfsw1FihCa3WIYmzhQq4tm7NEg72Z1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fPZ1/wKKGyIWsYvy1RlSSNG+GbjAJqZ+JdySGST7F9wcolY7xYm6s1pja6d4fTTBU
	 1eE8VPthXUpmG/AZAP19jBc+RU7917xgV8dTtZZgy+31vReehMboy9QtN6Zwi0PIHs
	 AVO4bkUn7ILIoC7SmPFATqUq5dAf4B7/q7D8kLqL2zQ3qK4h6PMXTQdpDpUae/jHxQ
	 +OVYpo3Zgdgu11McGuhh+qbDJBK2avmF6FORDGQHD2cT5n6i6YxM81IWT7AFnM/acA
	 +8YNMx7lVB8wU5dtRuEpLvtrrpzCgrAdpKF3v/f6u5/S1a+Dzj4WUxhU0RAZRTqcD3
	 YJc/mo7eR2LFA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 03 Dec 2026 17:48:17 +0100
Subject: [PATCH mptcp-next mptcp-net v7 3/6] mptcp: extract
 mptcp_rcv_data_fin_in_seq helper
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
Message-Id: <20261203-mptcp-fixes-for-siocinq-v7-3-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
In-Reply-To: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1943; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=XvCRVNdHcFvCXF0RZccPJhATh63waEirmXFstXFS02A=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF50YI50yvvHPzxBERvfrTq7xusUupF5nzmqSwTZ2h+
 2l20FLDjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInY3GVk+NioVmQ982/4lcKj
 gXeVDr+MKHIUeHvLWFmL12Dqia+XlzMyvMjWmar1+NSdY0d09/rtcjpyLVBG1SmA8aciW997kcf
 8rAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Factor the rcv_data_fin and ack_seq == rcv_data_fin_seq check out of
mptcp_pending_data_fin() into mptcp_rcv_data_fin_in_seq(), without the
socket state restriction. mptcp_pending_data_fin() keeps the state check
and calls the helper, so the DATA_FIN condition can also be tested
regardless of the socket state, e.g. in mptcp_inq_hint().

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: helper renamed, for mptcp-next: not urgent
---
 net/mptcp/protocol.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 45d0276a242f..56f06b2fb452 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -565,14 +565,11 @@ static void mptcp_check_data_fin_ack(struct sock *sk)
 	}
 }
 
-/* can be called with no lock acquired */
-static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
+static bool mptcp_rcv_data_fin_in_seq(const struct sock *sk, u64 *seq)
 {
-	struct mptcp_sock *msk = mptcp_sk(sk);
+	const struct mptcp_sock *msk = mptcp_sk(sk);
 
-	if (READ_ONCE(msk->rcv_data_fin) &&
-	    ((1 << inet_sk_state_load(sk)) &
-	     (TCPF_ESTABLISHED | TCPF_FIN_WAIT1 | TCPF_FIN_WAIT2))) {
+	if (READ_ONCE(msk->rcv_data_fin)) {
 		u64 rcv_data_fin_seq;
 
 		smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
@@ -588,6 +585,16 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
 	return false;
 }
 
+/* can be called with no lock acquired */
+static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
+{
+	if ((1 << inet_sk_state_load(sk)) &
+	    (TCPF_ESTABLISHED | TCPF_FIN_WAIT1 | TCPF_FIN_WAIT2))
+		return mptcp_rcv_data_fin_in_seq(sk, seq);
+
+	return false;
+}
+
 static void mptcp_set_datafin_timeout(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);

-- 
2.55.0

