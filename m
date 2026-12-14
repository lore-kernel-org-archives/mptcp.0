Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274097;
	b=ofDIjIJkyjAQOznmPDg5VUVz32OGpKLWnvzUA4k7x8aTXZozY0xu4tkujp/N8U/ralOt
	 gMQluDGANv9QoZfmNF+PdxO9PagzI+5om8VdDYuo3fbx/ufBriIpxLVVZVzQpQpUYyKt4
	 MGzQLEJge38SWUl5GqEuiKA/ndxhOD0eZpm2TIZo+jih9uL/LVI/85S/u64BU2V8Xg8iG
	 Dy+BaPve/KHoNpFY3I/XyVuow2612gC3KlNACH0QfI8HwC6dPczGORbgUuvFjbXNud8cC
	 9QSZ7yL1nNymdLBz4sln6yYKbm1GiyUAniP9XLeKVspEd6r2B7IeEYnVTr3zrBdqArg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274097;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OvlGZ4tBmO/Gj7Im3lBSiuTfHyIjVkkjln3ouBpJHg0=;
	b=Ox7BRpJNffA2KBrRYHTB+tIGD4Fbni1vNpSPOSfayC0cv3uz+D1e2u3X17HopaCk/40n
	 Qsi3X6f31FsYKPPr/msGBRfykgShTaY37SVhcoSG+wGATvIDwVu/4A1gkb66KXu1nS/U+
	 jD6KfCdhjnQy9A5LTdI0V5BoZTJjrezWQ75rmjIWsKu70MghYKFoGZoc03EZKhHQ3IayF
	 N83m7PCRqvJX7NqCNNQk0eontlE+jG3qiDCT/vp10PWA7KmGUcXotvSghQQiCIReVbGIl
	 3+BMakEIHvP9n00OBGIB6W2o+e3gMphHFQah0a32yTKzda/TuCIiacj3X8w8xh5LLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMnm5nxN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A788C606A31D;
	Mon, 14 Dec 2026 18:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMnm5nxN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4BE1F00936;
	Mon, 14 Dec 2026 18:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274097;
	bh=OvlGZ4tBmO/Gj7Im3lBSiuTfHyIjVkkjln3ouBpJHg0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gMnm5nxNEkPytjpl6109AfX4mBjH/PTYLWTzKVXfinAUFJJfp8NJgLJ02oWxuzHZP
	 ptB3vgbiPQhMVXlVS9ZSeN75qZbc9+JwuP4pHQu4amM9JbyyEMVhLPZ3bqPoFcT6Lr
	 TBhSO2amsFQpo9AE+5BE+hFyty7DO7+rAXkM7CPe7c92XtereB3GPjbArWom8QY9rc
	 H8z8GGrVZL5O7/bdIYG2ItcO6visDfC7Z7R+R+d0quolDFB9O9j31UDbFlgOhTuCR8
	 w1iir4HY5FRam6ZrFnaumYn79t9ZSEaPulMlzw0nV/icZTSA+5huGstAJkNX3bHWAv
	 oe2NJkDopLqZA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:17 +0100
Subject: [PATCH net-next 07/13] mptcp: don't charge a subflow twice when it
 joins during accept()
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-7-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3114; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=isZqaexcATIq1X7lBHz2btE8v8IPqB89uGnfpBJtFGw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLK9HBzOsXCg5p+PztkucPdZdiuH7g3ml+jhtQt+F7
 17qsPxORykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQi8hkZbl9Xb2IK53Ez+cm0
 0/1l+J75C8ydGN8dWvFU0ODn+0ilKwz/He1qOa9kMPQsOSZvarpq2pby9wdmWk+8aOHkKmb28P8
 qPgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A subflow that joins an MPTCP connection while accept() runs can be
charged twice to the memory cgroup of the server, for the memory that
it already holds when accept() charges it. Nothing removes this extra
charge.

At accept(), __inet_accept() gives the MPTCP socket (msk) the memory
cgroup of the caller, then sets its sk_socket. From then on,
mptcp_finish_join() gives this memory cgroup to a joining subflow, via
mptcp_sock_check_graft(), and each page that the subflow reserves is
charged. Because accept() owns the msk, such a subflow is added to the
join list, which mptcp_graft_subflows() moves to the subflow list
before charging each subflow for the memory that it holds. A subflow
that joined in between is then charged a second time for this memory,
which will be uncharged only once.

The window is short: from the end of __inet_accept() to the start of
mptcp_graft_subflows(). And the extra charge is not zero only if data
was received on the new subflow before mptcp_graft_subflows() gets to
it, while a peer must not send data on it before the fourth ACK
(RFC 8684, section 3.2).

The fix used here is to skip, in mptcp_graft_subflows(), the subflows
that already have a memory cgroup: they got it when they joined, and
their memory has been charged since then.

This issue has been found by an AI code review agent, while reviewing
the code of commit 224b44824737 ("mptcp: don't charge a shared page
twice at accept()"). It cannot be triggered on demand: the window is too
narrow. It has been reproduced with a 500 ms sleep added after
__inet_accept(), to widen it, and a Packetdrill script sending 1000
bytes on a subflow joining during accept(). Without this patch, a page
stayed charged to the memory cgroup once all the sockets were freed, and
none with it:

  memcg sock: 4096 bytes

Fixes: 6228efe0cc01 ("mptcp: leverage the backlog for RX packet processing")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index aa4472ff5213..394acacf2dec 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4517,8 +4517,8 @@ static void mptcp_graft_subflows(struct sock *sk)
 
 		/* Subflows joining after __inet_accept() will get the
 		 * mem CG properly initialized at mptcp_finish_join() time,
-		 * but subflows pending in join_list need explicit
-		 * initialization by the loop below.
+		 * even if pending in join_list. The ones that joined before
+		 * need explicit initialization by the loop below.
 		 */
 		mptcp_data_lock(sk);
 		list_splice_init(&msk->join_list, &join_list);
@@ -4541,7 +4541,8 @@ static void mptcp_graft_subflows(struct sock *sk)
 		if (!ssk->sk_socket)
 			mptcp_sock_graft(ssk, sk->sk_socket);
 
-		if (!mem_cgroup_sk_enabled(sk))
+		/* Got the memcg when joining: its memory is already charged */
+		if (!mem_cgroup_sk_enabled(sk) || mem_cgroup_from_sk(ssk))
 			goto unlock;
 
 		__mptcp_inherit_cgrp_data(sk, ssk);

-- 
2.55.0

