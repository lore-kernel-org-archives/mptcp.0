Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819369;
	b=oxssUzthQC2mWxT3C/m556bC8dPhvBMjmBKK7KHJ9zJwYNzFSnxa2xm8MgVMx6p8s6r2
	 E+s1l8MvwqsE9p3MFH20l+Ore06g/HVMsak4WcVGvPoxTd4yWFR6JQYFz7QU/tNFhIvJD
	 gcU2ZqjdcgdBDwUXv/7metIaIvN+eb+O3Ets6GyQWapw/tMPiX7EICp+fzlkzpYtYSGWT
	 X6vls6fErUoRHpKfBDDztgOhrsdyo/9k65iFMxyf158uDKoDf6AstVx1Mg4tsCdJN+Ajd
	 b+jkel6MezqL+Z5r2VAHv5UGWw7OaYVORtV4CQ79jlcOzSBMBO9DX35nXbbzJLb1tSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819369;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ke+2OV6hdpOIlg9jErMNm5mVivIiszG8K2Ow+xczdnI=;
	b=qYQSPfRMzEpJD3D8150ouNVmBp9Crfbn/Pw6oCc0cp0CQzKKe89Eew2BpPub7RDfMpdf
	 ImYbareCcHaOwN6pOWcdaSkt5yxkSlwlgNy8Dtw40Fb1lBGfhrq3DM18raYtq/beMHrhC
	 f9Evhq07B/Djres+b8wJzELg60ylBGH1MWl4eqtW/FM+YBcqCj4jnHRfQm/3MOAadouOu
	 yHexQiKrUBNC8bpDpfSHGb0hlG5rjWYATiA/LTnZCjntzDVVY72q9b1YWtd4kYJMfJwAz
	 NfyuCGqmNK4od8JbRrLpFDbHOHO1fVN7K+kClVfpYMn9hCOp8CwY06vu1H4nd2TW6hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdlmpJ1S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF851606A32F;
	Wed,  9 Dec 2026 12:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdlmpJ1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AA461F00936;
	Wed,  9 Dec 2026 12:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819368;
	bh=ke+2OV6hdpOIlg9jErMNm5mVivIiszG8K2Ow+xczdnI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jdlmpJ1Szu4qmm8Gn1jqLhkoVE1+SQ5w8y5BfP8j/lI0cTsXyYL2fY3NaDVcxiXQR
	 cFVdOUyU8I+jBplu3FIcKrCsGyIiFJpx6hAuujcA4/GzfwnKZIBp/egx+43K0D/Dwo
	 491xHFZctYqRVzIDRX5BDIMfiGfTlGl/erzKl+Wi81Urkwmi9X+Nxkt2IKVIDY77M2
	 eZMd5iGuzvMngW16Iu5dCyqfAX9MQlCHznYyYUttE7CmUzrsIpTNA+Pd92CJm7PAc4
	 iSTgccfNvOBCLOvjMh7nImoMdD/+llmTSN7mzLVWFpvevQ+YY4Wot5f172MjdBDUzm
	 dlINjv1bIYFtA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 09 Dec 2026 13:28:47 +0100
Subject: [PATCH net 1/9] mptcp: arm the rtx timer if a push leaves data
 behind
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
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-1-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3691; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=c8K4giF1Vx/ApZEKb/uCTaYoGWftL1/O2edL6arzfmo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIlPafMnHAm1NU2Utvb0TYpPWKfIlOZOHfOhvvb7vb8P
 DcxW2VJRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwERWqTMy/Dh/SPT0+UONeQki
 xlZr3fbXRd5NfMD8LSPM5rJmpRzjGob/fnvYJilbvorkWzV/7YcZYvpPpjTmC5veMo7ZkaDl3PK
 RCQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Chris Mason <mason@kernel.org>

In a memory shortage, send() on an idle MPTCP socket can succeed but
leave its data unsent, and the connection stays stalled after the
shortage has ended.

send() puts its data in the write queue of the MPTCP socket, and the
push to a subflow leaves the data there if the memory charge to the
subflow is refused or no skb can be allocated. A push that leaves data
in the write queue has to be tried again, on the acknowledgment of data
in flight or from the handler of the MPTCP retransmission (rtx) timer.
But __mptcp_push_pending() and __mptcp_subflow_push_pending() arm that
timer only if they have pushed data, so with no data in flight and no
timer pending, the data waits for another event, such as the next
send().

The fix used here is to also arm the timer, in both functions, if unsent
data is left in the write queue.

This does not help a socket that has fallen back to TCP, as its rtx
timer is disabled since commit e2ab913f68c7 ("mptcp: do not reschedule
the RTX timer for fallback sockets"). A later fix will avoid a refused
charge in this case, but not a failed skb allocation.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
with fault injection: one skb allocation made to fail during a send().
Without this patch, the data accepted by this send() was only sent with
the next one, 60 seconds later here:

  3.007 s: CLIENT send() of 1,000 bytes returned 1000. Allocations that were made to fail in it: 1
  [...]
  63.008 s: CLIENT the second send(), of 100 bytes, returned 100
  63.008 s: SERVER has 1200 bytes
  RESULT-FAILSLAB [...] the_1000_bytes_at_the_server_at=never [...]
  [...] arrived_before_the_second_send=no [...]

Fixes: 2ea6190f42d0 ("mptcp: schedule rtx timer only after pushing data")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: sockets that fell back to TCP are not
  covered + how the issue was found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index cef861ea026e..c866fcb72ad0 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1809,14 +1809,11 @@ void __mptcp_push_pending(struct sock *sk, unsigned int flags)
 	if (ssk)
 		mptcp_push_release(ssk, &info);
 
-	/* Avoid scheduling the rtx timer if no data has been pushed; the timer
-	 * will be updated on positive acks by __mptcp_cleanup_una().
-	 */
-	if (copied) {
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
+	/* also retry later if unsent data is left: no ack may trigger it */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
+	if (copied)
 		mptcp_check_send_data_fin(sk);
-	}
 }
 
 static void __mptcp_subflow_push_pending(struct sock *sk, struct sock *ssk, bool first)
@@ -1878,13 +1875,15 @@ static void __mptcp_subflow_push_pending(struct sock *sk, struct sock *ssk, bool
 	if (copied) {
 		tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
 			 info.size_goal);
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
 
 		if (msk->snd_data_fin_enable &&
 		    msk->snd_nxt + 1 == msk->write_seq)
 			mptcp_schedule_work(sk);
 	}
+
+	/* see __mptcp_push_pending() */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
 }
 
 static int mptcp_disconnect(struct sock *sk, int flags);

-- 
2.55.0

