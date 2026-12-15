Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358089;
	b=2LCN1rnfNu6mqNDhxHP+iDagTsq0p2DKV+IKBl40vxwz8Cw6/ClRl/IJY1gqdpBgWS9g
	 TFhrwyD9uvnEXy86vFiwmmzRzWq+FLNL6cjvw+EyX+pvaZYY2Oe0TblZ8SH+lATtUbqFN
	 GPH19h1n6eCNva5MmbaNrZO8aFsx9yjf5ddIFKelGnC0jiWZOACquN+Ngf7bVrddzkDb6
	 WEMIEcjBM2fTqHLH2eI0YexJ0OvezjcugJ82I+mdsv6US3tJstFoAjWfBroV66W82SGd+
	 PF1bjbq9J8tOktLMol+Unks8Jo+A2c1zfva5b/H8zBflWxl3yOef0iFp+UXrYiAdNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358089;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7rRFo5F9lK4qBbOQR/Nzg6ZsU1fPTcozO2oj6mpIq9A=;
	b=Q1s1SQ/XsuDKLZYdviNqOC0JlOXXWLcRB8SN2AvNAqnYLmEZQYhYdj2He8VJ215t6NsK
	 L11xZdWbKY1/D0x03PVQJbrISg2zgK34ZUDnA6iN77bVrwjICIXY1O0bgDpL1HqrNC4nF
	 Ix8EWewAFgy5+APw8oyoLmzTKybbM95kcEjoeo0KCn0Eq/gsdBQbvlkbf8fzDiDQRgurl
	 is67+1nubww2A+jUVzWCi+cCJdhgPbRcISycajhiXgX3C/vkeefhxP38Jwm7JagV0ZdtJ
	 yea7fVi7Sjcokp4aDnSX9N2x0CnNxx6D9dcNrhw4FQTcuSoS24+0tLJpoUKqF5HMvOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpE0g9Of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ACB606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpE0g9Of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68771F01566;
	Tue, 15 Dec 2026 18:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358089;
	bh=7rRFo5F9lK4qBbOQR/Nzg6ZsU1fPTcozO2oj6mpIq9A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HpE0g9Of28EMcBYTe9KoBf+NMw0ufcXRHhXh6UeWTnbWBLdEivLhu/SSZh2EXFAbs
	 ULtK2BpMYVT9eKDtuE0JgACV4QvdJtwcGpwMMtbpoJSkzjT2be1WSTuTWo6iGm8gx4
	 3moz6XxHU5wIBPg1Ac1XuGWPuBaPMEHEHexkSWRWtFnqpX7R+nMg6Hm/priZHzanJs
	 gurDiXps+0lik7c5HUiMRUC1O1uyBt3DyHWlev+b31WNVnW5pPYI2ZPdNQ6ucp8vPt
	 CjiTdBU9rdMywsx7IBAsNJ6hq+Lk7cEPawSCuEi0WObxZQczxLMM/zl00c+n14u7sL
	 ZUnb1w+hWIf/Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 19:07:57 +0100
Subject: [PATCH mptcp-next v3 1/5] mptcp: no longer fully_established after
 a fallback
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
Message-Id: <20261215-mptcp-reset-mpj-early-v3-1-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1031; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=5yN7wWuOt1u9weVfI7GTzCWiS5MDwIX/mHTHYXDfR0E=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVm1hym3RXdrnFStxhPvbt4J9VB8Ik4k/Nu1y73dMto
 1XPZbJJRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQWtzMy3EmPl5zh57TAK3lR
 Muua7R+UDrR/PP/urY5/rtB6u3Q/CYZ/WnLcpde4WmINpvlKXmhLO5LyKvq4RMSWLd37WxTLIs8
 yAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a fallback is done, the MPTCP_FALLBACK_DONE bit is set, which is
protected by the fallback lock. That's good, but while at it, the msk
fully established state can also be reset, to easily prevent some
operations.

This is just an optimisation to bail early in some situations: with the
PM, or when receiving an MP_JOIN. This is not a protection that requires
locks to avoid races: the fallback lock and other variables are there
for that.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..b5cac6ff5eae 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
 		return false;
 	}
 
+	WRITE_ONCE(msk->fully_established, false);
 	msk->allow_subflows = false;
 	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
 	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);

-- 
2.55.0

