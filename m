Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621962;
	b=rRTlRrQOZfs0u/Gpws5l6nTOw+T8rAsDsQrzqvg3HA0HPF3XzrXixr3nSsCubfwdnHSw
	 TG4komXwogFw75KRZR9tlC8t1NSbtERg6GrCQ95U5SmzjS8XvjWXSEOEtpTc1SQxjpDLh
	 y4ul/fJGCD5LekwismGmu7fFND4F0FQThGetg6bsmOvvgIsgT2KH97KHS58vqJp2PnD/R
	 p2I5yq11TT8c/pWTEeYyEaseCppTVuAqxXWvANF9Afh+cbqmsxa7dXGLDNDMZHXchsWic
	 j0Sv+l8UkKmRig+XWJGYejRInsJgX1zPl0bJg0dmQzWJflzLoZLMvL2w0bKYmm8I2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621962;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CN+zzKQRVJMe+njCOTLFyd9XXAo1nlRExMk2M5gCnms=;
	b=5L0AZ2irJzQWMEyE47vTE6g94mp5QoaQFFQbFEI/nnygd1esfx84q2rGmHsBwvt0u4fU
	 v/Who5h2A6skS5RY2R9ELnAC1Ucyp2+ufoG2kRZRbUKaCTb7JeoOV4pPzUl0WxGFUI653
	 JQy7kcgKCEeA8IVFELLPi+5gGXZ8uRyHx/g0rFm/8eEWsDkacuNftfpizrzD50Z/H42Te
	 tJ2TGiGV6S9prKdFazCvEulFdSSbIb7mb9Y94DR5/C2vt0Ta41DlgUhRcxoji0tY0O8tq
	 18lxmcHH361sgg8/pIZC3pwWli5k4JtD3GGrh9+/fz9iVoTEelHTm1NFnlBYPbtaprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIUKcrAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9A7606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIUKcrAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B571F000E4;
	Wed, 30 Dec 2026 09:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621961;
	bh=CN+zzKQRVJMe+njCOTLFyd9XXAo1nlRExMk2M5gCnms=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iIUKcrAVS8h3XJmU68+gbw9SJEq8Mv6qYIQ6WWqHfGyGnZ+utd08XRRl6vZ4Y+Pep
	 Mvg3qTR/Cs0Ziz4QfggePMIKmCBVDFYL+Zevy8JqK2tI7svR0l5dGKiW/XyKGIU/pb
	 VBsTduI6jq7L0p0sfT7Lgk9MbIkpE/QM/MXCZuSlYErYY5rnYkEa0chfeKZYWAijCM
	 OGZRZEQaCXL8H2BZ27dVcDyvmNPbfebXwF/yulUCQ/OoqDqC0Sy11EJ5FuNxrJP5He
	 UwCJBry4mlEYuPQb4ka0SMuD48m7NWag60qaE+ZRDZ+WzV7SHgfgUCOVRrUhycxfZN
	 SPOFo2V66vRnw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:21 +0100
Subject: [PATCH mptcp-next mptcp-net v2 6/8] mptcp: csum: update snd_nxt
 before a rtx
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-6-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4393; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ZGFEoxOnw9TqRRf6cIhAdZqolM7fWvUvND960it+yVY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTjPEflOJMti9h4f7Z0Ni6gP35bwRy7cYu8x6aOkav
 v/dg6f6HaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMRUWf4H3t1YfqOQzd8T4bk
 P12UdyLooAjz26jt13L2rPxYUxJolMXwV2592CTxhhVyz0sM/9x7eyXYnkPs4ZF9uocrndXfHvL
 tYwcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With checksums, an MPTCP-level retransmission can also send new data,
but snd_nxt was only updated after having released the subflow. If the
peer quickly acks this new data, the DATA_ACK is after snd_nxt: it is
then ignored, and the acked data is kept in the send buffer until
another DATA_ACK, e.g. after another retransmission.

Update snd_nxt just before sending this data, as done with a push. The
new data is then also counted in bytes_sent, and no longer in
bytes_retrans.

This issue has been found by an AI code review agent (Clashiko). It has
been confirmed with a debug patch counting the ignored DATA_ACKs: there
was one per connection when the data sent on a blackholed path was
retransmitted on another one.

Fixes: d1918b36edca ("mptcp: fix retransmission loop when csum is enabled")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new, for issues spotted by Clashiko.
---
 net/mptcp/protocol.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c14a664087db..eaa43515378e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1835,18 +1835,8 @@ static void mptcp_push_release(struct sock *ssk, struct mptcp_sendmsg_info *info
 	release_sock(ssk);
 }
 
-static void mptcp_update_post_push(struct mptcp_sock *msk,
-				   struct mptcp_data_frag *dfrag,
-				   u32 sent)
+static void mptcp_update_snd_nxt(struct mptcp_sock *msk, u64 snd_nxt_new)
 {
-	u64 snd_nxt_new = dfrag->data_seq;
-
-	dfrag->already_sent += sent;
-
-	msk->snd_burst -= sent;
-
-	snd_nxt_new += dfrag->already_sent;
-
 	/* snd_nxt_new can be smaller than snd_nxt in case mptcp
 	 * is recovering after a failover. In that event, this re-sends
 	 * old segments.
@@ -1862,6 +1852,17 @@ static void mptcp_update_post_push(struct mptcp_sock *msk,
 	}
 }
 
+static void mptcp_update_post_push(struct mptcp_sock *msk,
+				   struct mptcp_data_frag *dfrag,
+				   u32 sent)
+{
+	dfrag->already_sent += sent;
+
+	msk->snd_burst -= sent;
+
+	mptcp_update_snd_nxt(msk, dfrag->data_seq + dfrag->already_sent);
+}
+
 void mptcp_check_and_set_pending(struct sock *sk)
 {
 	if (mptcp_send_head(sk)) {
@@ -3195,7 +3196,9 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
 
 			lock_sock(ssk);
 
-			/* limit retransmission to the bytes already sent on some subflows */
+			/* limit retransmission to the bytes already sent on
+			 * some subflows, or to a whole fragment with csum
+			 */
 			info.sent = offset;
 			info.limit = READ_ONCE(msk->csum_enabled) ? dfrag->data_len :
 								    dfrag->already_sent;
@@ -3225,6 +3228,9 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
 			}
 			if (copied) {
 				len = max(copied, len);
+				/* with csum, new data can be sent and acked */
+				mptcp_update_snd_nxt(msk, dfrag->data_seq +
+							  info.sent);
 				tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
 					 info.size_goal);
 				msk->allow_infinite_fallback = false;
@@ -3242,8 +3248,8 @@ static void __mptcp_retrans(struct sock *sk)
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct mptcp_subflow_context *subflow;
 	struct mptcp_data_frag *dfrag;
-	u64 retrans_seq, sent_seq;
 	bool need_retrans;
+	u64 retrans_seq;
 	int err, len;
 
 	mptcp_pm_chk_stale(msk);
@@ -3257,6 +3263,7 @@ static void __mptcp_retrans(struct sock *sk)
 	mptcp_data_unlock(sk);
 
 	for (;;) {
+		u64 snd_nxt = msk->snd_nxt;
 		bool already_acked;
 
 		err = mptcp_sched_get_retrans(msk);
@@ -3275,14 +3282,10 @@ static void __mptcp_retrans(struct sock *sk)
 			goto clear_scheduled;
 
 		retrans_seq += len;
-		msk->bytes_retrans += len;
+		/* With csum enabled, retransmission can send new data. */
+		msk->bytes_retrans += len - (msk->snd_nxt - snd_nxt);
 		dfrag->already_sent = max_t(u16, dfrag->already_sent,
 					    retrans_seq - dfrag->data_seq);
-
-		/* With csum enabled, retransmission can send new data. */
-		sent_seq = dfrag->already_sent + dfrag->data_seq;
-		if (after64(sent_seq, msk->snd_nxt))
-			WRITE_ONCE(msk->snd_nxt, sent_seq);
 		if (dfrag == msk->first_pending &&
 		    dfrag->already_sent == dfrag->data_len)
 			msk->first_pending = mptcp_send_next(sk);

-- 
2.55.0

