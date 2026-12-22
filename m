Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943349;
	b=3wk4pWvwNOEwMgVSqIipEUHWA1IsGuEZG31MIM3GeSD390P5csiITa/IlAQJfJMnotEG
	 j6nb1TLfBivNEcghl7JcljGvu2J4py8lag5DBbHNWwzZcTh07SUuYC/DtmqowkwnV1VGj
	 hbtcWl3rh2FGkeCtEL756Fh7RTrZZAXscK5ztGT0Sw8I0pT2dOV8b9zYPpSSlk3+J/upS
	 wLpKoW7a5UuaQkANxCQMqAM2/8e+SirCQEz61Ze4Z58305Gy1tMzkuJT4/d3v+uNfiLRj
	 31JmVubyiERgcHktaulW0vISEnUtl1JtlB83UnG5+JIqD0gzJ87iy9TzEWRGPjz6xsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943349;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gOPOInqSBQUXV7t4vB9LIDH2A+rvC8lf7WEr6tzrg10=;
	b=cy+vEy0+E24Sk/NGNUVNwltBlSSPLzzRI188tc9DaLh4CHiVrQc0+pdvq+oUXmr2AFml
	 ncSqbJTU8wLVMhnoJgGw6jjOWWAc3HD3styQI3W2Wexj6+PmYFftxKixPFTXRxlMzBGjb
	 I1qmMBXm5bbGr20CY1D0hHic5VQABHoict+KxdU1YiD/m/DPOKOCiHDRBlbIfmQbZjslS
	 7tUBKzStj612EGJxjajJom7ZskMPVW63TFruNvb28ZfQ5tC7XgDCFeR5nJXXgzebHo+ca
	 WpmBmATTuExT6dZKROvtbv1D/KStR4/j8uJ6hVuCIf1X2LmELyXiCBG/BbpL/4SChVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsnmmzrD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC620606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsnmmzrD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00531F000DA;
	Tue, 22 Dec 2026 12:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943349;
	bh=gOPOInqSBQUXV7t4vB9LIDH2A+rvC8lf7WEr6tzrg10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FsnmmzrDSIMCknL7Q+FlDXFX6CDnfBQX4BZvLaDAKdn6BMric/yhPkmkHolVDfV6d
	 9WxIiyPlZDhTuuS1pMTFg60BhKrswaEL9TePqoNW8zr8YIifsa/o12qiby4nMfX2oI
	 xDZr6ROE727I/D1uXc4F40avsc1Vb6BAT2hUhvFooh5d7AErTNY+TMKqqUXwcZ2DJ/
	 8jT25vK344WW6sxQZ+tEaJ3vAH5w5wFMKV9iXPN/XSonugcfEEOsZgd3Y+WSAscIrB
	 YrKIUl/fYI5rptrqKqbHXeBSZkywSwCv8/4j65EyQsN4YWpjjVeGLGX3C20YVBCi26
	 9AYZ1MGBwabYQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:36 +0100
Subject: [PATCH mptcp-net 09/13] mptcp: detach refused MP_JOIN subflows
 from the socket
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-9-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2440; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=YpoicGlfGUVn6gexcfF3xCpGZY0xQxYit2rNLF/37TM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CtSnzDIyO3kyRX6rTfKClCnm+2Ym1YdOWp4v1KgUY
 Bzazra2o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCI3LjAy7DPZfPJq270GjySW
 Rbanbk6+uGhh+oWcxoefPv+oeMibNpXhf/GBjp+xNan3GFSKdl/49fz1wYe5FwI/H/t6KT17Qar
 wVg4A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since the commit mentioned below, a passive MP_JOIN subflow added to the
join list, while the MPTCP socket is owned by the user, is attached to
this socket. If close() owns it, this subflow is not detached with the
other ones, then refused when flushing the list at the end of close():
it keeps pointing to the released socket, until the worker closes it.
Accessing this socket via this subflow in the meantime would be a
use-after-free.

To fix this, detach such subflows when they are refused.

This issue has been found by an AI code review agent (Sashiko), while
reviewing "mptcp: close the subflows from the join list", and confirmed
with a debug patch keeping the MPTCP socket locked in close(), and a
Packetdrill script: in the meantime, an MP_JOIN subflow is established,
while another subflow keeps the connection open. Without this patch,
the worker found this refused subflow still attached to the released
socket.

Fixes: e777a7fb06b1 ("mptcp: grafting MPJ subflow earlier")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for an issue spotted by Sashiko
---
 net/mptcp/protocol.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index ea68d63644de..92bd78e5575d 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1127,8 +1127,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 		bool slow = lock_sock_fast(ssk);
 
 		list_move_tail(&subflow->node, &msk->conn_list);
-		if (!__mptcp_finish_join(msk, ssk))
+		if (!__mptcp_finish_join(msk, ssk)) {
+			/* grafted when queued: not orphaned by close() */
+			write_lock_bh(&ssk->sk_callback_lock);
+			sk_set_socket(ssk, NULL);
+			ssk->sk_wq = NULL;
+			write_unlock_bh(&ssk->sk_callback_lock);
 			mptcp_subflow_reset(ssk);
+		}
 		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
 			closed = true;
 		unlock_sock_fast(ssk, slow);
@@ -4389,9 +4395,7 @@ bool mptcp_finish_join(struct sock *ssk)
 			list_add_tail(&subflow->node, &msk->join_list);
 			__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
 
-			/* In case of later failures, __mptcp_flush_join_list()
-			 * will properly orphan the ssk via mptcp_close_ssk().
-			 */
+			/* if refused, detached by __mptcp_flush_join_list() */
 			mptcp_sock_check_graft(parent, ssk);
 		}
 	}

-- 
2.55.0

