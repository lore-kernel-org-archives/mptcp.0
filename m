Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621959;
	b=Plku7Rb3pN8FJM0j4ZEycQVkKgqBA+Dgwc3GsNOapeOkQMi0MQF8XsykmXwUp8B8Lqb3
	 ED5ugExATxMQVWC9q5MG7+BUvQbsvk6MWglxSPHeA0zegMZWpc53UjUDKUPGEhY+B51hL
	 nS1ze+NgFg5d8xMjlpNtUbEhTEM9An+4v8irVOpG/MCoGb3tmz6B4YFeFcbGfa4C1KH4y
	 xu6ds/3GaKheuBXqIywI1DiWtgIQVkmkp1CsuGXQpMY/bZLsfoSlN8zclpNavO3CIMWC2
	 VuXlwd1JxiLs/3EJypu9SlxjuvvA0TzCA0RZKAUsq2U3QgG+KBgmMgqI1lFZY2v1j1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621959;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bUTNrLohy4kYXl/WFZ8pW1b0x4Tl0n03MAg8bBuV/iE=;
	b=QXwm+JR0WolTj+aZKO9pK+kq5VCPetPu66jGza4k9He9jlTR4DjTE1QxnbLNM61Kq+PP
	 dg8MfMsoL5BF/9tmCOCoEAHTZLWlK95YpWoy/M7ryUfnO6VxiojfD+3pSBcNUaN1fhDTO
	 g5lsOkb68JPHjmOqFowTGfpTRb/sLC0dLSwH035gs9O4rqGjm2SyxMUWEWmuO7jZ7bH63
	 PaWddajCz1P5gvmDdkFjphWIutPD2LghlKDwh6RG6EQvZFSjRJUEaJY5WivAVLtP4M4s9
	 mnKv9chIYzd5j8IHWdu6xZ5i/Go408aP7/XZp1AMzij/BZvPWE5bxJj99xQYhBBZclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpevIVIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E9E606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpevIVIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B96A1F000DB;
	Wed, 30 Dec 2026 09:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621959;
	bh=bUTNrLohy4kYXl/WFZ8pW1b0x4Tl0n03MAg8bBuV/iE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UpevIVIUAsta+wUV6AWSoG9KnWybSHtLCWag+Tbc6Sc+U0AoCscyy9pLte2ndAG2t
	 ZSLKCNgctlEZeam9J6lgnNpZscdkvQ1fN3dNOI+W8XHbbNwoFfP+pg12W1LBwO7pVQ
	 wBuT0mlANNp6hbwJP1VZqSmJJcP4MTEE8m/HAnlDO9Tua7TPQcxY8ve5hc8CErKpxB
	 pHrJxmkDJTf4g5mJIhF3d7aMmBIb8w8rM54eD8gGXM8xzwF95MLNHAr7lLvdYj21fL
	 Q47dPnWIFGiWk8Es5mXdiWuM454xDcYNTxYjTbffPAi/gcPQK9GQIbBRRbcZZfOFgr
	 CIGyYJXmLC5Pg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:18 +0100
Subject: [PATCH mptcp-net v2 3/8] mptcp: csum: update the send head after a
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-3-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2549; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=IgryajjO03x9tjUkIpUWnmfv9Ih7F0+FN72awIkfD8M=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTv3zdUh9Od/m6mdXkUMNK1b3aa0otyh6GMZcKlFzN
 ion4d/5jlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIlMnszwP0lZlW2+980Giz2J
 tmVrjttmN9y03eBldN6S22656JbcWwz/jH8sXHKHTeRe8Xa9hni2/x9Fbz2Z/ft5AEOq9bM/CRl
 reQA=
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
 - Clashiko: the other issues when new data is sent by a retransmission
   are fixed later in this series, for mptcp-next: a DATA_ACK ignored,
   the counters, and a pending DATA_FIN only sent at the next timeout.
---
 net/mptcp/protocol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 8423cebd9844..9bf4dccdf16d 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3274,6 +3274,9 @@ static void __mptcp_retrans(struct sock *sk)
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

