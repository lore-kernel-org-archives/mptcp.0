Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102457;
	b=KMsFV/K0XOuTmdtWTvuSB/ydKJQ5xR37wsAbuROZLgiRaXlMuwyCNaVlRpuSl7bbY793
	 86u7Up/oy7FKC/Mhdmeklrwc0CMwLaNsuKApUzG7OHSsHQi1EjIdqDUDZxh68njDz7+PY
	 NxxtipV7B2a52OCX3zgE40Q16Z6YBZVjd30/27y1ZZ0vYA8edh9+p/q/XCXkIhk4hoxHx
	 wziDUBNsgVlmWHZEH/dU5/q2ruGs++Mf7ziZfFdDOHcLz19hslX/UwTQgBVXDfaB+y3l7
	 mWZtQbDMlWNNu5XhlWJpWJF4WxQSsOe3LiZrlZRNLuq+lchtyQiM5NawI031V5zHs2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102457;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I2EPyPlwiQCea7mrvmEC0N7cszDLQUebpWJ/DnP4Wls=;
	b=04Q0YbTHiA+9XjC6tTiq4ph1DcwtIAG+Wn8M97W7pJIyUno02WZC1Lf8E34ExFvzU7oY
	 VQ6c705majFsj8v3fqCoLdEhkidXFIzLstDZ1ktr/zwb10XAn7HfFlU4I1y8f/duzRcmS
	 AkntRTUWgpSkNnBO0S29nDmFrp38W0zg1wHv1FNxCgknCJOlyIIQXBtHTmVmhc1WhcZqU
	 6yFTN1Pemt7A0IZQ2tXnA62kl/7tz8B9umG5YoKA0ohRprQ3opZlqRb/OlqDHMijqigdC
	 w8O695wWMm9FPpA2M9hByMkehN/IEh38+PBzMid/o5uZPP1lj80TTtnl/yUUfAXhWGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqqKwuux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C348606A31A
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqqKwuux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BEA11F0089F
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102457;
	bh=I2EPyPlwiQCea7mrvmEC0N7cszDLQUebpWJ/DnP4Wls=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=KqqKwuuxcPRIPjPKQSV7XzwABROeHGo3CSXC7cIC4H/R1DbRauc0yiY8Xdgg+AQkC
	 duaZWyP67f1o5HEs1EfO3bnYrxpj8u4WXMx5M8M94QqEM1zsXFb3XZLT7oZr4/wvxP
	 Ak9rsfxAMhWLdoygzMgwgCkSlFZOL1Ys1VSZ3OqatceFAzNhbI8jujgJj8K7O0TWYj
	 GaRogugPjfwPDDHBsLWSShjMSuVDCnoXA+VHXfKuHHXzY6b9lcIDpFz65V8P8klUAs
	 yHE61NyVKvQHOYEwxbO75A+dcluvEL5MNSe0J6d48cWb/p/JRAoPn/S6xbWuN75M58
	 UNwd+TCWkofLQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v6 2/5] mptcp: extract mptcp_data_fin helper
Date: Tue,  1 Dec 2026 13:20:46 +0800
Message-ID: <1c4070e92afa9f32e52861b2204836d3ce395b9c.1796101973.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796101973.git.tanggeliang@kylinos.cn>
References: <cover.1796101973.git.tanggeliang@kylinos.cn>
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

Factor the rcv_data_fin and ack_seq == rcv_data_fin_seq check out of
mptcp_pending_data_fin() into mptcp_data_fin(), without the socket state
restriction. mptcp_pending_data_fin() keeps the state check and calls the
helper, so the DATA_FIN condition can also be tested regardless of the
socket state, e.g. in mptcp_inq_hint().

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index abc56a1bd07a..a6780579fda1 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -565,14 +565,11 @@ static void mptcp_check_data_fin_ack(struct sock *sk)
 	}
 }
 
-/* can be called with no lock acquired */
-static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
+static bool mptcp_data_fin(const struct sock *sk, u64 *seq)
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
+		return mptcp_data_fin(sk, seq);
+
+	return false;
+}
+
 static void mptcp_set_datafin_timeout(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
-- 
2.55.0

