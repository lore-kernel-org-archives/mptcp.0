Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819389;
	b=Vtl1r4bTRNp3kKoeYwaLVN6+Edqs0cY43pdtncIme/lwG9bJ+zZWVXBFbPkV66d/1Vlp
	 3BtNovkd5SuB55cTJxbi4uUEOADTKp55qHs+YF5o/kaIWJq+zOKt12ML201EEwIggJj0O
	 jEe0+2QnAm/SfRVf3IDQ0UHENMsYn+KYu9noVfChkviywqD3nfliTx2q3nso6H0CLBw26
	 BrgaVVoCW5eZ27/+mlqbqEEDKFwdmlR8zbkGlCjcuEXv9dC5E4bOe3R86Tn0XbG4TRHUc
	 K0E+97xIq7cLmw5Y0MbTXE3tfSd9vx/NCLT1u4vfCtDlOb0W94slXNvYAl1FGU+rUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819389;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Aae21XInhogdQ29Eh3H80LapkgcwGOmclI3mO9Mk2sM=;
	b=cVMC3Uz/QQ6qyazEH6lGwWD+U+Nv0YkaAdYViSiG9Sx3YgA9avqxvHzEgCPbbNVIy5cM
	 w8eN5ab+s4YWM169AB83YfEMfmWCRXUWap+Jg+MVWE1yw6iVWmzKBL0QuJqZzXDlBr5iA
	 mZC81hI+lMKYyXw6AUX0jCn71xY+WIRVmAJkF/LEeyodtq2D7HinDHm5XfZog6mLW3v83
	 /7eZwa8KBOpjglytnko+F25BPSLNfK8O2MzLPy7mNwNLI7q59nmzu4AvKzgv4L/RMHUfj
	 0tvTWk3rnTyMk6dqYd4Op2lvaTRA+LcLUXnNVigP9gHI3F5Kq6rKy3Ll6IRWNYmMstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hns1fsW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738B5606A68B;
	Wed,  9 Dec 2026 12:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hns1fsW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ADF41F0092B;
	Wed,  9 Dec 2026 12:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819389;
	bh=Aae21XInhogdQ29Eh3H80LapkgcwGOmclI3mO9Mk2sM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hns1fsW2o32NonXx0vRL0jSBISnK6X3if6jusdgxVoML9PcRpFFrk+SyRS7kiVOIm
	 EImV6JOh+r8R75O0ZjZZyna7J8aYpPavTmvgw/FnfXFhG1fZnv0SbLB8OUzhvI1rVb
	 84+Wmow3nm3iSWRKmxGFpQylpHzMM53yg3q9Awvkcmf5PYOkyqbV4bG0mG/XysgcDE
	 kgVl2m/aRjL+0gM07ErsLwshBO02+zti3Epqp1NZZ5XaGrgN8waFMsFkbXCs0Q84iv
	 T5qtYGKO1qZR1IxlwZ6R8l3zRfJOnwUfzMRP1M3sj4No3cgnEDwxWtd6HBH3MQMVtg
	 ufvFdw043Lk6w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 09 Dec 2026 13:28:55 +0100
Subject: [PATCH net 9/9] mptcp: don't resend data acked without MPTCP opts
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
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-9-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6306; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=My7K+w2PeZD5cGhxH/DVUtv/s6h7ZUdj39Fo19TEW5A=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIlPRc1Tzxttfxixkzfa5MZHeX7NRQd1qeamZx+01X9c
 o/kudunO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbySoHhf2b9nrNPN7WzdzmI
 K25/oyTrf9/5bktNMuvpabeu+rTEnWRk+KxcviDuj+qtom+r7Nuqp4iGL8yzvK7V7OZueTf4r3U
 gIwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The previous commit resets the subflow, instead of resending data that
has been acked without MPTCP options, but only if this data had already
been resent. Data acked without these options the first time was still
resent once: a peer that had fallen back to TCP alone, e.g. because a
middlebox removed the DSS of new data after a zero window probe,
delivered it a second time to the application, without error.

Track the TCP sequence number acked with MPTCP options, to also catch
data acked without them the first time. Only before any MP_JOIN subflow
has been established, also for the data already resent: after that, the
peer can no longer fall back to TCP, and the Data ACK can be omitted
when its value does not advance, see RFC 8684, sections 3.7 and 3.3.2.
On a single subflow, a peer omitting the Data ACK like this can then see
its subflow reset if this Data ACK is lost, as before at the next
resend, or if it drops data after having acked it at the TCP level.

This issue has been reported by Clashiko, and reproduced with a new
Packetdrill test: data acked without MPTCP options was resent at the
MPTCP level, instead of a reset:

  dss_resend_after_bare_ack_reset_server.pkt:28: error handling packet: live packet payload: expected 0 bytes vs actual 1000 bytes

Two other new tests check that this data is still resent after a join,
but not after a join rejected by the peer.

Fixes: 119d51e225fe ("mptcp: fallback when MPTCP opts are dropped after 1st data")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/options.c  | 19 ++++++++++++++-----
 net/mptcp/protocol.c | 11 ++++++++---
 net/mptcp/protocol.h |  2 ++
 net/mptcp/subflow.c  |  2 ++
 4 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 7274ece00bfd..d69f9af2e499 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1046,6 +1046,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 		pr_warn_once("bogus mpc option on established client sk");
 
 set_fully_established:
+	/* the peer can no longer fall back to TCP */
+	if (subflow->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
+
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
@@ -1278,11 +1282,16 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
 	if (!check_fully_established(msk, sk, subflow, skb, &mp_opt))
 		return sk->sk_state != TCP_CLOSE;
 
-	/* MPTCP opt acking the old data, not an infinite map: no fallback */
-	if (unlikely(subflow->old_data_pending) && mp_opt.suboptions &&
-	    !(mp_opt.use_map && !mp_opt.data_len) &&
-	    !before(TCP_SKB_CB(skb)->ack_seq, subflow->old_data_end))
-		subflow->old_data_pending = 0;
+	/* MPTCP opts, not an infinite map: the peer did not fall back */
+	if (mp_opt.suboptions && !(mp_opt.use_map && !mp_opt.data_len)) {
+		u32 ack_seq = TCP_SKB_CB(skb)->ack_seq;
+
+		if (after(ack_seq, subflow->opt_ack_seq))
+			subflow->opt_ack_seq = ack_seq;
+		if (unlikely(subflow->old_data_pending) &&
+		    !before(ack_seq, subflow->old_data_end))
+			subflow->old_data_pending = 0;
+	}
 
 	if (unlikely(mp_opt.suboptions != OPTION_MPTCP_DSS)) {
 		if ((mp_opt.suboptions & OPTION_MPTCP_FASTCLOSE) &&
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 24c8c68ee664..bfbf33ec3a4b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1038,6 +1038,9 @@ static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 {
 	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
 	msk->allow_infinite_fallback = false;
+	/* an active join is added once fully established, see options.c */
+	if (!mptcp_subflow_ctx(ssk)->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
 	mptcp_event(MPTCP_EVENT_SUB_ESTABLISHED, msk, ssk, GFP_ATOMIC);
 }
 
@@ -1500,10 +1503,12 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		copy = 1;
 	}
 
-	/* old data acked without MPTCP opts: the peer may have fallen back */
+	/* data acked without MPTCP opts: the peer may have fallen back, only
+	 * possible before a join, see RFC 8684
+	 */
 	if (unlikely(before64(data_seq, msk->snd_nxt) &&
-		     subflow->old_data_pending &&
-		     !before(tcp_sk(ssk)->snd_una, subflow->old_data_end))) {
+		     !test_bit(MPTCP_JOINED, &msk->flags) &&
+		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
 		tcp_remove_empty_skb(ssk);
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
 		subflow->reset_transient = 0;
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index be756d292776..550aed4f2c59 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -118,6 +118,7 @@
 #define MPTCP_WORK_CLOSE_SUBFLOW 3
 #define MPTCP_RTX_ENABLED	4
 #define MPTCP_ORPHAN_COUNTED	5
+#define MPTCP_JOINED		6
 
 /* MPTCP socket release cb flags */
 #define MPTCP_PUSH_PENDING	1
@@ -644,6 +645,7 @@ struct mptcp_subflow_context {
 	int     cached_sndbuf;	    /* sndbuf size when last synced with the msk sndbuf,
 				     * protected by the msk socket lock
 				     */
+	u32	opt_ack_seq;	    /* highest TCP ack_seq with MPTCP opts */
 
 	struct	sock *tcp_sock;	    /* tcp sk backpointer */
 	struct	sock *conn;	    /* parent mptcp_sock */
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 973024a1ff4d..856bebda076b 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -587,6 +587,7 @@ static void subflow_finish_connect(struct sock *sk, const struct sk_buff *skb)
 
 	msk = mptcp_sk(parent);
 	subflow->rel_write_seq = 1;
+	subflow->opt_ack_seq = tcp_sk(sk)->snd_una;
 	subflow->conn_finished = 1;
 	subflow->ssn_offset = TCP_SKB_CB(skb)->seq;
 	pr_debug("subflow=%p synack seq=%x\n", subflow, subflow->ssn_offset);
@@ -2159,6 +2160,7 @@ static void subflow_ulp_clone(const struct request_sock *req,
 	new_ctx->tcp_state_change = old_ctx->tcp_state_change;
 	new_ctx->tcp_error_report = old_ctx->tcp_error_report;
 	new_ctx->rel_write_seq = 1;
+	new_ctx->opt_ack_seq = tcp_rsk(req)->snt_isn + 1;
 
 	if (subflow_req->mp_capable) {
 		/* see comments in subflow_syn_recv_sock(), MPTCP connection

-- 
2.55.0

