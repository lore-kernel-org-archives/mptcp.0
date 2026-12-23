Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023984;
	b=fvCCbgVurceHoSOn53oN86avRznF7hlBIRiq4dVqUoYfgyvbGY7yiYsoXxEV/dDqT3By
	 TCR6agxMsr3mBtqpOvpUs2MRB1Sjt9zx9Cc4EsZ0q4oBPJ1VcmVEWPPvdDamPKWRwXdjN
	 LzaEuRaj1fn+uop/hSj2MPhkSYifYNOa66lIYuH6ek+GFYL1tRPIYtlpt3rR+0JpHOU4s
	 ERdbJpsVE+lrl+trgGeN/u7RhvRuw1STzsFVRxDdDd7XZQwRrU3BuZFyu+YZYHv7oz1Hn
	 JZoRo0xKXtQHGMut/rcEHYIWTB+B2pvGgwCCjYRrCGRXRBDhwL7au5pLWjgvNO0loeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023984;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TfNvo2tpr0x2TWQQwDtazrGU7k82eT4wUtr88306AzI=;
	b=FigJRHPz6YuqZo3wsTJ760fjVjlCjwd89a4+M3oJnbxtjn+Hiop5jstLgf/+LgXImL3A
	 Eo78B0Ir24AXQQBpTL9oxmdoXgaL/B5W4Pzss/hVPLWvhAfW3o9/0zPginBtxzLtNDw4C
	 DJs9Vxot5O48lUcKhIh9WwF5rcGSwW2rGG7/wwZa6mCnjOnuM21xYKDyMqPjfLmFJ4Vhb
	 d0Hz+SOzcdlYrpgwFNmqKgt2UxzlhrduOAHtTAaODF2QzcoTgl5DkUI0kdwlw2gcdi0Vk
	 S4xk1j+B9P/ucirhGdnoTaOgIUyoZDO/AltdIvgzCzQs239GGu6IJ8wDmYKklNm6gbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBWNNZfj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817E1606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBWNNZfj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914641F000DB;
	Wed, 23 Dec 2026 11:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023984;
	bh=TfNvo2tpr0x2TWQQwDtazrGU7k82eT4wUtr88306AzI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IBWNNZfjHehebB8kcfISvasF5j6f/Lfk8FxAOmC90O0OfIJb410968QYtOCY1fv1K
	 gbGS6FGjHjST71JdjBRd7Jib/AJZDYZxH16DilFgaTanGTEpD8arMpS/AiR+wEPxJg
	 KJw81a3KyOBNUeZklt25IbFzw6vgHP+HuZ6XNNgrVZq0DmzIMTKjHBd+E1kry0Q1sd
	 c7X7somie3s0J28Z+GAw1JpGbO7zwWbrJFTScOptESTi1CetpfM9tEx1JBiHmmg6qZ
	 NkVqgTMx7nQ+OQ2hoR9Rbkd6DrUc7lkJyv6Xwe4jDzuwQd7sFLEFK0FWnR9B6+z3yt
	 YpmigYl03fVVQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:22 +0100
Subject: [PATCH mptcp-next v7 2/9] mptcp: pm: stop ADD_ADDR rtx after a
 fallback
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-2-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2165; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=qk/zyMn8bWMek/DuP7B99PWKTWmoTOtfDRVm7LlqlIA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V6s57WTz2HxjPvvu6IkFFsE686pLF0dPT/PZkF/++
 fRO1dU7O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbSp8bI8Flm5bsu+SOJih53
 At1tI/dKueiLtLqcZRA4bXRAec75GIb/VRUVV867cPU9vyJ4ptZqw9nFm5p/fgz4+aBFqcCiYuF
 iHgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After a fallback to TCP, a pending ADD_ADDR can no longer be sent, nor
echoed by the peer. Its retransmission timer was not stopped: an ACK
without the ADD_ADDR was sent the first time, then the timer was only
rearmed, at each RTO, until the end of the connection.

Stop the timer in this case, similar to what is done when the connection
is closed.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch skipping the connections not fully established when
removing endpoints. It has been reproduced with Packetdrill, by sending
data without MPTCP options to a server waiting for the ADD_ADDR echo: a
kprobe showed that the timer was still firing after the fallback, and
the extra ACK was visible:

  add_addr_fallback.pkt:29: error handling packet: live packet field tcp_ack_seq: expected: 201 (0xc9) vs actual: 101 (0x65)
  script packet:  1.210507 . 1:1(0) ack 201
  actual packet:  0.377759 . 1:1(0) ack 101 win 1049

Note for the backports: the function has been renamed, and it is in
pm_kernel.c in v6.12, and in pm_netlink.c in v6.6 and older.

Fixes: ae66fb2ba6c3 ("mptcp: Do TCP fallback on early DSS checksum failure")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -next: the impact is limited to one extra ACK, and a useless timer.

v7:
 - New, for an issue spotted by Clashiko, while reviewing patch 7.
 - Note: "mptcp: pm: ADD_ADDR rtx: always stop the timer before freeing"
   modifies the same function, but without conflicts.
---
 net/mptcp/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index ba4de4a7fd2b..7d6e02187f98 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -385,7 +385,9 @@ static void mptcp_pm_add_addr_timer(struct timer_list *timer)
 	pr_debug("msk=%p\n", msk);
 
 	bh_lock_sock(sk);
-	if (unlikely(inet_sk_state_load(sk) == TCP_CLOSE))
+	/* closed, or after a fallback: the ADD_ADDR can no longer be sent */
+	if (unlikely(inet_sk_state_load(sk) == TCP_CLOSE ||
+		     __mptcp_check_fallback(msk)))
 		goto out;
 
 	if (sock_owned_by_user(sk)) {

-- 
2.55.0

