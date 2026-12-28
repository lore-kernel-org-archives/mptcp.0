Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483925;
	b=3G9k8KRZOsZRhmEAzsQnhqOwT0Gt/gn/KfWC+gfT1+NCJYoM1xNOGHEjKip6I+RjomLI
	 HAFUncsHhBPj7w5rbHcdFo3HrH74UyexIEROJyFPitynMDZarNBTJ4Q+b4mkkaIr6DGHi
	 Rw1ehmhuDH648g7+DryslRAI20mAk3dyo0m8tN2CzI8jHamYlxnHNqmpPNtpYbFLOuqQw
	 HSQFzxpDYihh4WZB4JmAfvqWrMMd1UY/1h8swUCI3pa7s+Z8Gn76sWi0GKa/v2kZQLesb
	 YUM2vmjoer5S0C9fsfnfuMC5wKfpzgmk0EdeK4nHAYCrg9NefOh9/VHF3NxUb0jL+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483925;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l6lqdXDl28b6F6bDKNhRolcLsxKelWeBHpyo58jRLjI=;
	b=hxJ9z7KDf6xaFsY8v8SfQf376PkA9sBUVx3OjrAfpzxhccOoFD0xlo+yVyY57Ks5rSno
	 rSs7wDVjCI/GIWHxdog4d6PvSy+0nmSVTWc2exg6A2yEVwGJZF6rLzfcrmeG2nfidyN1H
	 gIhJfMLgN4KoIBkn3Q671TS4FksQhYaWoOZVRkTtUsohW2gbXtR7ffD0BIM6Kes9wbqPD
	 lCLJ55aWtAjEueBGwpCGSzUUxrTKP5Gg8stZV1s4dANx1L2XWHIB3ORUY74PIr5f6z09c
	 fzhCIY5RULs8Fz0/GngVkc0GqSMuLCeev7wjn5+DfqK6CgToqjVK2EmKwVah0nweLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RkUjgF/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1CA606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 18:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkUjgF/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1925C1F000D9;
	Mon, 28 Dec 2026 18:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483925;
	bh=l6lqdXDl28b6F6bDKNhRolcLsxKelWeBHpyo58jRLjI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RkUjgF/U38QpY7ztG8qpqxMyLljzDH1JkQ+4PgWhNLzN7DizNLQ4tsUzwtVYWzkRr
	 wXR9HROl5BJBYfO5y2HZBkNXDyzEfPr+MZsJLMlqawMFLTqDOon2AdKw8/rttu5MXG
	 HJKUU25Tn00ozw9KEsFJjfQIKTdOxdjuXw+QemIRFsr/9jIR9dbXb6SBj4AcminKyO
	 /D5qIXLBJit8dv+z49JyHBa+qYGmMZ89rNmLz02/F8ec7R/PNfXUkv/osw6EdJefB1
	 Ybgzvkm19JxOVJ8LmcXbuzRaB+ZM+sEUxzBbow5gDgmyXT3VXbQjmS6KbvGie4pooW
	 VLZohn21sJzxg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 19:51:54 +0100
Subject: [PATCH mptcp-next mptcp-net 4/4] mptcp: merge small writes with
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
Message-Id: <20261228-mptcp-rcv-small-skbs-v1-4-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4386; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=xp12y5NUueyOBQzbICYen1/B7EyiAGr0duTQfUQfR30=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKN1p+vDGqa9YQ7T+X0zgmvpz2OOX9bXa7+gqD/a42zH
 18tatqa11HKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRU6YMf/i5rBK0Trgr/1Vz
 1xUVPVP4Rlz2f52ih3ag5AqWo7plpgz/A0SF46x+rV10cc+V0AOfyh66XS/46l2/UoX14eqShVX
 l/AA=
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

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
 net/mptcp/protocol.c | 12 ++++++------
 net/mptcp/protocol.h | 12 +++---------
 2 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 9dbf5b0d0678..5564ea0b9f92 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2185,10 +2185,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -2231,9 +2231,9 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -2251,7 +2251,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	if (copied) {
 		/* mark the last dfrag with EOR if MSG_EOR was set */
 		if (msg->msg_flags & MSG_EOR) {
-			struct mptcp_data_frag *dfrag = mptcp_pending_tail(sk);
+			struct mptcp_data_frag *dfrag = mptcp_rtx_tail(sk);
 
 			if (dfrag)
 				dfrag->eor = 1;
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index beab71c957a4..25a4726bf8a0 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -488,17 +488,11 @@ static inline struct mptcp_data_frag *mptcp_send_next(struct sock *sk)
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
+	return list_last_entry_or_null(&msk->rtx_queue, struct mptcp_data_frag, list);
 }
 
 static inline struct mptcp_data_frag *mptcp_rtx_head(struct sock *sk)

-- 
2.55.0

