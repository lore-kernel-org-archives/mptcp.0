Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203562;
	b=doiR7FOMbnabNVp3zh4CnK/3Ndn/MXaETC4zto3HgHYrOEtRgcVMKERyBU43fwZM1Fgo
	 Q8pkHSnXH7Esil10NFZ8ykgPu81kmByhkwD+sm0P6Wy/Kmzq9M5kU4JomJ7vaM5862wzJ
	 RBij7EIfis7Tk+gYoV1BxxK/2wm8XIBgHr3TLWNAKdDDim6eVY2EF2OzPrvSrKX+OGCHx
	 /KggiUQwnlvWfONfaFmv+xyCExNWrCSSY7fak+jwIUt/OUKM3+6ict9Q1IiGiUh/QddRj
	 9DqRSTkxuti0w73XZd8NRNw8y1Yv7Xm1H6gSwsCeec8pDC7E711OzwnupezpGaOa/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203562;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I2EPyPlwiQCea7mrvmEC0N7cszDLQUebpWJ/DnP4Wls=;
	b=3bgzD3PuA3cPNz4sWpa5MaAscmFgxZKyUFCkYgjF4s69Aw7R2F2fSYL6fX7mEZdNRei4
	 INd5yqSBxIjyrHNPGHbFGoyxtocCsWeRoWaIyVTZ1Gb6whCZNnSjIoS2SvgZL5HpyJB1y
	 Poj+XsbqJuJvG4eQMUIiZxR4TiTPX/xt0MhcuePoFjwlBxa292G4xWV/gXtr/TbimXXJ/
	 k5HlQugr0lJe0qSduZrcJPSeYB2fCWNqaYpxXxgztcadWidNf6eIA0BzSLCPkwKvr+7Vm
	 PUGHOhCTBKKKn4R3poBEzaUEOALWX04ojRMQoOjdB88216YoaIQMgrdiSGNmSvlI3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQEtyV5v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B3D606A325
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQEtyV5v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182241F00897
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203561;
	bh=I2EPyPlwiQCea7mrvmEC0N7cszDLQUebpWJ/DnP4Wls=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=lQEtyV5vwIFjgMfBeA1ITNt6u3TKerAscWvVzGSEqNLCxBF/Kc/TkC8Gu0tdx/6Lr
	 520nt1S7rNcgOI8dY+u1+U04JUIDMjMro5DTNywnbo/eKpBSnhVMv1Tm2KERzv3ybk
	 gxKXoHyHSOsk887JbethXKGlg2h7eiVbA8J+D3uXCxueegYuUDbmltBtAZWhMMn1dV
	 RLSYgd+xV7vJOYosQ7UwZ1jRtAFW+W6CxGFchvkW43o/h8114g06vQ4W62DirYoZuf
	 3dN2/pPZQfmT/RWvzBOQOK1xVLwq5Y4rJ+CUgUXSydbwJ/Ha3yMPNSx3rJ/20o76r+
	 /bQD6+2GILsDw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v30 2/9] mptcp: extract mptcp_data_fin helper
Date: Wed,  2 Dec 2026 17:25:38 +0800
Message-ID: <73849bd7232a93194771d82596540ec6ea148037.1796202728.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796202728.git.tanggeliang@kylinos.cn>
References: <cover.1796202728.git.tanggeliang@kylinos.cn>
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

