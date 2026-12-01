Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102455;
	b=TP068cbI8IcRgs23zjnnEJ87nnelbOA7wWM3C+1NrLEZoutusNkIuX5J0zbl9+WldAS2
	 JDbmCUzV7ijL8Jn4IEm02sCu+1XItp09NPt3wqvkFsBYkA7FvIouOx2k/f4LXABN5DNN6
	 gop5vpj5YweEuw6v9OMXzWA9F/MnncUXCLmdTgcV3HzZ7xfltRdU2dTHVCXnmGTPFH/kk
	 dDgrvG7QZeSuLNQDGNF/gCnsfXdsJIulcAKvcBHWBkF8vFXefRlmq9v2J+mI8pMnUlIh4
	 CUnQaYXlAGjxbrU2yCaDY6gkUKz22JTeOdc4XTX79pfCZeMc+mcsQ9C0ggNgYZF2iPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102455;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NFNzh91tbQdiyxi7IP6yiJT+7oj/8RUWKocD/Crocso=;
	b=C/HCzrG+7ibkvrc1q/w4B0zaDZWOzs1xFH28Tohb+jy2qBdVajOdcVimTwV+uPMmmODH
	 6YAaFN6dCl6mvDo52lVa+g/ql/GWzbGyJ/EvdaN3kqJtOdMynvVZAoIQhZ6GqQgQ+9/Rh
	 2zbxdufFD7L/RCQ8ONTpSlkrjpRg7WZ4JfFiQH3Lke0pzyzaAhB+ckLtQB2hi4pAwUYow
	 3iGv15ppl5zcz0ZGkS4rE+IMRd5SneVfwZJSMe9iGuRJfq1NRce196iQ6jY+/oteeMy7J
	 G4i76S19YBMWOYpKSwZ2UTsRAy+Q2k3HL0hYrREenPLXfA4MuBJTGTgfCpm+C+a8B0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bU3ZKz3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A638606A31A
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bU3ZKz3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3631F00893
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102454;
	bh=NFNzh91tbQdiyxi7IP6yiJT+7oj/8RUWKocD/Crocso=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=bU3ZKz3HQo6QiRLctAhPY37oUWboVBIb5UydCQfjpYmPH4UG3ZUAx5shmNnayIjpJ
	 FCmnl76rs2+OTSw99mpLgGofd2MHwUuk1633uXpd53VLwWucNxKgjwDqWVd+4kbcQO
	 85+/kqvWFj6nf904OmuBSRZSBH7pem4619Kjn/MM/IehoLYzSrZCwiRTFGkVxtUCub
	 1t89P+QVZ0m7ww6tLSBtufY0WEvd33bXwZ8SqnYci+30qUGNW0iiR+2yTInJ2YdVmz
	 0lat60c24dO3M294bs4hGfIDs6dPimyXXatTE9zQ0T8GBUC6rJTZKPGu3qUV4rGm1z
	 PH1ASp00GqZ8g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v6 1/5] mptcp: add missing memory barriers for rcv_data_fin_seq
Date: Tue,  1 Dec 2026 13:20:45 +0800
Message-ID: <553549de17fc550f6be4fe52fb7f43d82c6403d3.1796101973.git.tanggeliang@kylinos.cn>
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

mptcp_update_rcv_data_fin() writes rcv_data_fin_seq before setting
rcv_data_fin, but there is no write barrier to ensure the ordering
is visible to concurrent readers.

mptcp_pending_data_fin() checks rcv_data_fin and then reads
rcv_data_fin_seq, but has no read barrier. On weakly-ordered
architectures, the reader could observe rcv_data_fin == 1 with a
stale rcv_data_fin_seq. Since the workqueue guarantees ordering
between mptcp_update_rcv_data_fin() and the worker that calls
mptcp_check_data_fin(), the worst case for opportunistic readers
is a short delay until the worker runs.

Add smp_wmb() in mptcp_update_rcv_data_fin() between the two writes
and a matching smp_rmb() in mptcp_pending_data_fin() between the
two reads.

Fixes: 3721b9b64676 ("mptcp: Track received DATA_FIN sequence number and add related helpers")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/options.c  | 1 +
 net/mptcp/protocol.c | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 05b9c66aaed6..7c5e748105ea 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1204,6 +1204,7 @@ bool mptcp_update_rcv_data_fin(struct mptcp_sock *msk, u64 data_fin_seq, bool us
 
 	WRITE_ONCE(msk->rcv_data_fin_seq,
 		   mptcp_expand_seq(READ_ONCE(msk->ack_seq), data_fin_seq, use_64bit));
+	smp_wmb(); /* ensure rcv_data_fin_seq is visible before rcv_data_fin */
 	WRITE_ONCE(msk->rcv_data_fin, 1);
 
 	return true;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b9c6e5a615c8..abc56a1bd07a 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -573,8 +573,10 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
 	if (READ_ONCE(msk->rcv_data_fin) &&
 	    ((1 << inet_sk_state_load(sk)) &
 	     (TCPF_ESTABLISHED | TCPF_FIN_WAIT1 | TCPF_FIN_WAIT2))) {
-		u64 rcv_data_fin_seq = READ_ONCE(msk->rcv_data_fin_seq);
+		u64 rcv_data_fin_seq;
 
+		smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
+		rcv_data_fin_seq = READ_ONCE(msk->rcv_data_fin_seq);
 		if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {
 			if (seq)
 				*seq = rcv_data_fin_seq;
-- 
2.55.0

