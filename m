Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799438;
	b=GjIThF3pa07SKterzMvyKt9LDai02UvRqTXtLbyyADh3cF0mTx+GWFdyYI0CPForBeI3
	 RPqR58vnv/W+F3E2E7N0Er6PNNVWqnbsBoYbSnWJEa3AqzNkFqoW9hk/P23cih20QpZc0
	 6K6/aXPvml6/Uva51U7GPRBghzHrxQJCV9vM9XsNW8uwv21bztrUt6NwWojsSATzoY3Up
	 3yLu4KN8iJYAAm7XmIUWPlJByjDiSROPggXv91bl+c4TvfocGOLyRKa0BtIwLKoXoQaI1
	 fvi3+ogQTg/xalEMTOjTihjm77rCff9Q/KCJu17dg+yKhur4LtvqNFBWt4EK1bqTV5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799438;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l1bTzkGDXXqOOVmJrexlyLbuPqY77PvYihiNbbcMbi4=;
	b=k3PbqLtmagcTD1TiQzfbTxBgk7kfhrSWOGVFg9Git4CsWnhC6e0CR9nQUxX71XEd+K5h
	 Lt17uvRyysy2tZr4+r+EOCs7vEO0mFmi+5XcdldPUCT1RNUrO6bhyYCVPN/hxCagy5Gkh
	 90d41Nyk7PK3MZFBmNsJdazB19X4A2r3UZNXPp3/QpQVPPKr8cQouJ6ZjUSjVvCgCk+Ib
	 sWJUG9gUtmtcrxkYzil2qW0LDdYbni3t1WTkIBVpAmGyiy14syi9AZS0tEkifzHcNtyO2
	 2KcOIUK59Ljjy9ja8g6bzYgrLzUJmIuZhC9PBucc99IwR6Y4WiP56/RzMnRBqEmqErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAXY+m0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1872F606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAXY+m0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4CF1F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799438;
	bh=l1bTzkGDXXqOOVmJrexlyLbuPqY77PvYihiNbbcMbi4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=OAXY+m0ryi050fmSLnBGlalhjkYFtx+82vak6V2qXZovNoCQehQZrbYWyF2phrS13
	 QuHS/w8k9b0NXySk11wuvn9BSqv0dtFV0ED6GUAQaJzTYqaLNn5MRNhfhMF2JR4IBf
	 NRgvhGShfzTnv1D+0RQIJISn0NRB04JkC1olHEe+nUBrxiMRKcibglQ452WhycblX3
	 ZESolOee5TMrSTy6oD01fUuu1VUIBziFJR6AwAj4iErpVfzVKbWE92S/1gR4sOXmqe
	 pvQEeSDDvpZ8h9dqBT+KwjG7TasMHoKWTFcKO3iIc6XLmN3u/L5bLOhCwZl84tCPr+
	 kbrUbFLgoH5Mg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 03/10] mptcp: remove redundant orig_offset in carve_data_frag
Date: Wed,  9 Dec 2026 14:57:01 +0800
Message-ID: <966dee5031d942291991532f5e4d3db2914c8a4c.1796798997.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

mptcp_carve_data_frag() already receives struct page_frag via its 'pfrag'
parameter, making the separate 'orig_offset' parameter redundant since it
merely duplicates pfrag->offset.

Simplify the function signature by removing this unnecessary parameter
and directly accessing the offset from struct pfrag internally.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 8e710d09e3b3..69b6328b4ac2 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1312,9 +1312,9 @@ static bool mptcp_page_frag_refill(struct sock *sk, struct page_frag *pfrag)
 }
 
 static struct mptcp_data_frag *
-mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag,
-		      int orig_offset)
+mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 {
+	int orig_offset = pfrag->offset;
 	int offset = ALIGN(orig_offset, sizeof(long));
 	struct mptcp_data_frag *dfrag;
 
@@ -2178,7 +2178,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			if (!mptcp_page_frag_refill(sk, pfrag))
 				goto wait_for_memory;
 
-			dfrag = mptcp_carve_data_frag(msk, pfrag, pfrag->offset);
+			dfrag = mptcp_carve_data_frag(msk, pfrag);
 			frag_truesize = dfrag->overhead;
 		}
 
-- 
2.55.0

