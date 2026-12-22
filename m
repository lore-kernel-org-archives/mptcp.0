Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932336;
	b=pg4VoWetEESk5E1tRZMskqP5L7cGYD/UaRWrgmEZxEIP7uiCLRO4C2wZlw55Vz8lxwNZ
	 OARlbMfUxTHplOI8pFeB08Qw/jWCa0CYAF82Mvc8jnJycFDp4kxASf9gFHC7JJtW0sPIv
	 ii8h9BSUWD5Dm9HGkhk+ljl1Zga81w9xEPGMDjmuJQ+Ow8MLCrCmAtIhnelcsb3uQzRvf
	 vK9mAxOzgsxZNb6daPghmdXP1N+ECUd1jzJxdht7iks2V5lQXpRYy2H+Hu9IucXy8qlwy
	 ZrxXtUzt8UPEwmiYo5sbC/d5VfKNjF7MJh6OS+vKhB5XbbY4OC0bP97EXxCAWWKxxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932336;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	b=ve3nvLaTcGBazvb1QedshOZJwoeupHWbNxa89JRu5sgGGDS+TUPZjkYMhVN9ty2V/jDc
	 ifLM1Z/DdboYnkihq7n0FI/SovZTzEBLj2qnE80HJeW/4NFjTbcj7OlCECGRgvPCgi8JA
	 mVEpXE+i8hq+uD7WHQztQzG2QFPiD9m6URBfGnz+vNPOjIhW3+t8Ym6S8IEWF8NXd1/cf
	 aTh5CKIquVf4lz37tAspDrU9oCajMM5ms+JSjJU9ZtQxeBf9Csv7GRJDqx9BMq/taVhlN
	 OZkjDTZFM38MLpAPh/D5fjAEGwBYLc2kcVb+WExtL2zbTQB6ncYDt0/TXRqF2e2nfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfkLBdgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815E0606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfkLBdgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BF91F000DB
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932336;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=bfkLBdggXb9a/f6Id28jajrTI1sbH3hcoyC1cLM18e6HDI0DX+EkAAFIWSyRunpIg
	 YtdpvrwpcxEVrNzcHj7OFbleV+SIAMeEAouYgoaI5hf0ajXExbZ1xLzTcGfy0GygrC
	 rf4jSyvq6oLyOJHFxs3+46dYof9vMUUlxvR9EyUuylq0a0LLoOsNHZALseAY13NgoZ
	 IuQgiBok6n4f1AYlesFifoyFi+FzFof+ENzCZ4lBgXvq4QL8Ncv3dacykcrwD1aHCs
	 Agy5Duxpv8w8AG4s93PveblCw5zzy/6Azbp0fCv58YQgplYIUavkKmkV8H6MAq8WM3
	 JLIgzvAxsG9kw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v19 2/7] mptcp: remove redundant orig_offset in carve_data_frag
Date: Tue, 22 Dec 2026 17:38:45 +0800
Message-ID: <ae334f96369ab07765807085054c6169b84db69a.1797932095.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797932095.git.geliang@kernel.org>
References: <cover.1797932095.git.geliang@kernel.org>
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
index fbc0b1700206..99ac6a61284e 100644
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
 
@@ -2176,7 +2176,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			if (!mptcp_page_frag_refill(sk, pfrag))
 				goto wait_for_memory;
 
-			dfrag = mptcp_carve_data_frag(msk, pfrag, pfrag->offset);
+			dfrag = mptcp_carve_data_frag(msk, pfrag);
 			frag_truesize = dfrag->overhead;
 		}
 
-- 
2.55.0

