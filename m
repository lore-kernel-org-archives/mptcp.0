Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621963;
	b=jUaoJs+r9xjY1qhntG9b1sMat1PDtaRV7DfLyN488f6/LsdNINvwRyJFwdlcog4pDOzN
	 0KXh9TRFPJ/368+JWNXXSqVfoDY5s4ziQMnmVWFsRlQZFQSNJIi/hEImHbpPg9BvioNDI
	 qgcBlNoqz5Hz5NFxI9vTiHbL+n3tLTmWL7viFT5tbO1YmtaTzdWh7BPv9b9IEfA5WL0ou
	 h4V/stFEe3qnog+rAs4qPfVsjdZoqC5/CUKV/zC46Up9ejzMPdd14/dB04o1wL6G3M0hJ
	 PukesT17srUbhY+Qw6QwqC1dUTIw1pSB0Eut+rDa999biFWAm0NiX7cGflC9NBAL8+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621963;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FYi+zDFpRg7av+m9vpkMY3kBP0OotzsQvdwbgy6pbIg=;
	b=ZKXDcR7RmUbFLFwzqZ6l+/C45h3chXobDGT4V8LA7UKFH8Ma9PtfeHMQ0FUAhhiTQW3c
	 nhcLDVYdJUJcXkjtLyUTlBbKaLX8TzIU0lrcSG8CbiKK9FEmb7/o6xK3QWHgpSXsJ18mi
	 raY/Ind9nPPQCpeqVJdJ670R5W3rYcDnr+HOgyXwT7JR3vuy7eojXmLCfndrw7QKm8mLh
	 CV4bqeOUiVk0q4qEJeXbrkjNeZaQbycKD3r+83470GFm2bxoiui5RWeKhYibq2jW/rHIx
	 JDTIghgpiEYZO2tBVhd3iFeZzxqW//Da4vQ9GbbKJuaJ+llH5hgOPcCBm28BZxGXdHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atWMtMph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D1A606A682
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atWMtMph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19DDE1F008B4;
	Wed, 30 Dec 2026 09:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621963;
	bh=FYi+zDFpRg7av+m9vpkMY3kBP0OotzsQvdwbgy6pbIg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=atWMtMphtKfXauI2jYOp8nFw6U/itvTYksm3aoNThlZ83j9OwbPZOetyT1gnBFNiK
	 U+0ZiYuwJss6mh5351teT1EyEUWEIcWJ6lUQn87bA8YBwbXqvheq6HJAsgVYIItmcq
	 N1i9gHlejnjx/wKvM0h8mC4SOxmay5GNl9OEsLxrsO1WP1Ycs90PN8XoT+xwTufPx7
	 2nc+0msocDh1fkeFbK6wNzS5wfyFvFUuldly5G9yMtFzdZP8D0E40D5gjNY+49TY+D
	 IABiM+BaPhDkN/5T55uxHwb//L6hjKTJveTDf8H8rIM37MmK01FPikAEnATLoCqmr5
	 8abjTipVD3hmg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:23 +0100
Subject: [PATCH mptcp-next mptcp-net v2 8/8] mptcp: merge small writes with
 data already sent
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-8-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5372; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Gz8xXeZq83hviKx13jjZtCcTko2MSEdv+3Hf7SaIo7s=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTjNZL3u1bOeJk7GrnCpO/89Tuq/DwVHO8Whf6LXFM
 yZ9vfFvU0cpC4MYF4OsmCKLdFtk/sznVbwlXn4WMHNYmUCGMHBxCsBENu1l+Kc0K6/U+Ml+i4gg
 EX1ZTvNiF+UrfuyVt6doX1c9NO90yzxGhvOX3t8W6Un8b297tOh+9d/rvUzs9ix7RO3v+wa9+Pa
 8kg8A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When the receiver drops data over its memory limits, the sender only
resends one data fragment per idle subflow each time the MPTCP-level
retransmission timer fires, so usually every 200 ms at best. With small
messages, that can be so slow that the connection looks stuck: each
fragment then contains only one message, because new data is only added
to the last fragment if it still has some data to send.

This has been observed with a receiver setting a small SO_RCVBUF, and
two paths with different latencies: only one message of up to 82 bytes
was resent per timeout and subflow, and transfers of less than 3 MB were
not over after 160 seconds.

New data can also be added to a fragment already sent. This was the case
up to v5.10, then restricted to the data not sent yet, on purpose, but
without giving a reason, see commit d9ca1de8c0cd ("mptcp: move page frag
allocation in mptcp_sendmsg()"). What has been sent is not modified, and
an ACK cannot free the fragment while mptcp_sendmsg() owns the msk
socket. The retransmissions then contain many consecutive messages, as
with bulk data.

A fragment can then more often have a part already acked, followed by
another one not sent yet, e.g. when the window is closed. Always free
the first part: this was not done when all the sent data was acked, and
the application might not have been able to send more.

This is an optimisation, not a fix for the stable versions: it needs the
previous commits improving the retransmissions with checksums.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: free the acked part of a fragment when the rest has not
    been sent yet, and mention that it is not for stable. (Clashiko,
    Sashiko)

Notes:
 - To be applied after "mptcp: csum: update the send head after a rtx",
   from this series: this patch makes its warning easier to trigger.
 - The fragments are still not merged when the same thread writes to
   other sockets in between: the data is then not contiguous in memory.
   To be improved separately, if needed: resending a few small fragments
   at once is not as simple.
 - The MSG_ZEROCOPY series uses mptcp_pending_tail(): easy conflict, and
   this patch should also help there, see the reviews from Sashiko and
   Clashiko on its v18.
---
 net/mptcp/protocol.c | 16 +++++++++-------
 net/mptcp/protocol.h | 13 ++++---------
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b42d4721511f..de15844e5ac6 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1295,7 +1295,9 @@ static void __mptcp_clean_una(struct sock *sk)
 		dfrag_clear(sk, dfrag);
 	}
 
-	dfrag = mptcp_rtx_head(sk);
+	/* might have a part not sent yet, even if snd_una == snd_nxt */
+	dfrag = list_first_entry_or_null(&msk->rtx_queue,
+					 struct mptcp_data_frag, list);
 	if (dfrag && after64(snd_una, dfrag->data_seq)) {
 		u64 delta = snd_una - dfrag->data_seq;
 
@@ -2230,10 +2232,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 		if (!copy_limit)
 			goto wait_for_memory;
 
-		/* reuse tail pfrag, if possible, or carve a new one from the
-		 * page allocator
+		/* reuse tail pfrag, if possible, even if already sent, or carve
+		 * a new one from the page allocator
 		 */
-		dfrag = mptcp_pending_tail(sk);
+		dfrag = mptcp_rtx_tail(sk);
 		dfrag_collapsed = mptcp_frag_can_collapse_to(msk, pfrag, dfrag);
 		if (!dfrag_collapsed) {
 			if (!mptcp_page_frag_refill(sk, pfrag))
@@ -2276,9 +2278,9 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 		if (!dfrag_collapsed) {
 			get_page(dfrag->page);
 			list_add_tail(&dfrag->list, &msk->rtx_queue);
-			if (!msk->first_pending)
-				msk->first_pending = dfrag;
 		}
+		if (!msk->first_pending)
+			msk->first_pending = dfrag;
 		pr_debug("msk=%p dfrag at seq=%llu len=%u sent=%u new=%d\n", msk,
 			 dfrag->data_seq, dfrag->data_len, dfrag->already_sent,
 			 !dfrag_collapsed);
@@ -2296,7 +2298,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	if (copied) {
 		/* mark the last dfrag with EOR if MSG_EOR was set */
 		if (msg->msg_flags & MSG_EOR) {
-			struct mptcp_data_frag *dfrag = mptcp_pending_tail(sk);
+			struct mptcp_data_frag *dfrag = mptcp_rtx_tail(sk);
 
 			if (dfrag)
 				dfrag->eor = 1;
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index da7aa174a526..2af2cbb8842d 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -491,17 +491,12 @@ static inline struct mptcp_data_frag *mptcp_send_next(struct sock *sk)
 						     list_next_entry(cur, list);
 }
 
-static inline struct mptcp_data_frag *mptcp_pending_tail(const struct sock *sk)
+static inline struct mptcp_data_frag *mptcp_rtx_tail(struct sock *sk)
 {
-	const struct mptcp_sock *msk = mptcp_sk(sk);
+	struct mptcp_sock *msk = mptcp_sk(sk);
 
-	if (!msk->first_pending)
-		return NULL;
-
-	if (WARN_ON_ONCE(list_empty(&msk->rtx_queue)))
-		return NULL;
-
-	return list_last_entry(&msk->rtx_queue, struct mptcp_data_frag, list);
+	return list_last_entry_or_null(&msk->rtx_queue, struct mptcp_data_frag,
+				       list);
 }
 
 static inline struct mptcp_data_frag *mptcp_rtx_head(struct sock *sk)

-- 
2.55.0

