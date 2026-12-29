Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586932;
	b=IH2XQiL0QhLr2qbRrED50TM7iUUUdgu8su0fCwJ+DI/NAEvLwuaB+z3GbOCfo05tUKL0
	 aZ6/F8Lorx/4GE6hK2vsVp6nYo3pXMAGBTO8D0wPwXSfwKQXLz+pz/DHmScVNLEGeQ69I
	 rFCCzRbCBn//q/BG/Hs07JLklBy78T9fuVY2Hn6xR9IBrzcaun0hlA3skjdol8rygdnGp
	 RCANmA9I3ht5O3Gw90+hvW1iYvY8FwH0JnzE2EcTwCRftZ0+V8bkL6d8GG3eWTQgwjDxt
	 8lqHCc2ViR9EaZNpYzqupJvwvgKCoUrzNdjvSptrMiE+VuQbdCuX8Zfcv75MuhVWhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586932;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qRxqeItPLEdNShIRAoAH+gKFwIZ80w/cY3XoHidvbQc=;
	b=GbuSJx5pVGDNR3tOC29YTSKHwuSzq9MKX90rPKdy6bYfNz68PZwE62b/d7EFDnaB9bvL
	 6yIWiyhu6jrlSjIWtzcnagWDkAeaPE9E1cQJVAE7owNKSF+Kpvl5JtyAWtXsnxltnOxTG
	 oa2pCzqbKiq32ekqHUPj2mrP9dW9FM6s2GN0hpS6RVnQpfrWEZV7XtVRY0cO1vm4wuzrY
	 xbvtkHZWtDEkmPSkxd4TX1Pa2bgN1kHSOnffpJONE8Gk5ThY4r4jbuwXsde38cOlm2T0S
	 pndxtus7SK9axJTotId1gIOfyW9EnyhlqbxDhqg5haCreZMvjiNxlbGM8NyQnI0gdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+VwJV6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD89606A68B;
	Tue, 29 Dec 2026 23:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+VwJV6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47ED1F000D9;
	Tue, 29 Dec 2026 23:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586932;
	bh=qRxqeItPLEdNShIRAoAH+gKFwIZ80w/cY3XoHidvbQc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=R+VwJV6IY1+dBg3jDnEQdMWqwwv98Wg5Un1RSfAjOmkHH+5ZnbtkyDtejaVfIjV7q
	 9v/cVlHik9eOjU5f0vOEpVn0NqBlQ4sORz6EiRX8jSJkumjgZywKpQsFqZUyTSpDgB
	 phgp4N2gg9taDzcgrN4ipjODzcQUPB6MgZzaeoy86ehxG6H2P5+G1GZ9LrIEUNvyNa
	 hwDcCpvxwjM2ACX6Bgp6Ql8rUhgATSfMs1fq58bUe/toqxeum1M5Ph6ZQdtEmbitqP
	 CFGYj/jXlCT7D6C0oewNcwt43pIpAyj/+vBEEMEzqAZjnntk/o8F5alNOZkhhd4TiI
	 h2mqZAZnM8/Wg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:15 +0100
Subject: [PATCH net 07/11] mptcp: detach refused MP_JOIN subflows from the
 socket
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-7-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=fcN9jo09Rn/4DQuzT6j/kSC+ELqfJKeoKN9ANOeIXCc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnCSrnPbE/vGtqP8RebmBN7Jz+nsp8/ZSxw1nr7zsX
 HiaYUp2RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwETs7zD8FTz/88S/6bvF3IPS
 xL5ufX5uXm7Qli+iJzvzo2v03X6w6TD80zbvvvj85fqEvUsmz5p05Dtr/qykCR0nazbfzLW37OT
 4yQoA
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
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: "mptcp: reset the inode of the subflows on close" and "mptcp:
graft subflows queued during accept()" are going to be sent to net-next
later. They fix two other issues, not new, and without real impact.
---
 net/mptcp/protocol.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 23bed4a200b0..17737c1c341e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1090,8 +1090,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 		bool slow = lock_sock_fast(ssk);
 
 		list_move_tail(&subflow->node, &msk->conn_list);
-		if (!__mptcp_finish_join(msk, ssk))
+		if (!__mptcp_finish_join(msk, ssk)) {
+			/* if grafted when queued: not orphaned by close() */
+			write_lock_bh(&ssk->sk_callback_lock);
+			sk_set_socket(ssk, NULL);
+			RCU_INIT_POINTER(ssk->sk_wq, NULL);
+			write_unlock_bh(&ssk->sk_callback_lock);
 			mptcp_subflow_reset(ssk);
+		}
 		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
 			closed = true;
 		unlock_sock_fast(ssk, slow);
@@ -4327,9 +4333,7 @@ bool mptcp_finish_join(struct sock *ssk)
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

