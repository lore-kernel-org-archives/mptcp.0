Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643648;
	b=zUrzR6xZT+474qh8IYm5Ri1M6SA9OZcRwEDsprEXzUw0aFNNwxngZ0xAGvSmhT62DsGV
	 eDI8NH1jKU2HWG8ZRotNg3xsyBNmsfTCoqeJGmlr1VyGZXxr7sV7r+PfuvH0ul+ED4hFq
	 BSl2QsaTM1VSnXw8Zb56ScUi9BFOPrMmYe29MdQ5TQbhbl8okHFK+c6YMMBpk2LBOcOox
	 TV0+Gxy8+yKAkFbEpB+iE1oeT4zYICF4XMTQrFnodK0Y6OdY8qw1Zg1Su+0+y2RxAWaiM
	 l72cIzOxpI0cI8EdBp2Hf+hkLsrhwEeAxhH9YXDWF0IIB/H2fjtV4xqxWylxaPXC2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643648;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pwnpCFnpPilK8XsSYUxeHCvOMKSj8uiNpq9OMw3oj2A=;
	b=wPO9YI56Mwp/elKxw5516/Iyov9kQS2DTZBAGxHwmG7XfynUK2UVuPbeBo3zv3WJ/1un
	 vehyADa6EeNGFoGNW8gSFH+5hiKSaXeEpQ83giSP0g6p1OOOokT7K/i+v0u7X3RRoLten
	 v3mbtZ7apl5IGnNenHuPh26jdYpBZqO3kPqA2gni6aslqcjKud5dBU4R16/gR/nEUsGPj
	 fALrRqWD9PyOYQ0D5bk4giUqEIvEaEBJZR98Oa5JKNId/o/IK2uu12tHGY3yaCiZ3l+E8
	 ebA30IrQvBPr60UR66nIC+j8VW7hI4BaelB9KzFm3GHTIUA7omDwEg6lMkbGP42oksA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LJbLMCuX;
	arc=none smtp.remote-ip=91.218.175.188
Received: from out-188.mta0.migadu.com (out-188.mta0.migadu.com [91.218.175.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C8C606A686
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 15:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C8C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LJbLMCuX
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ZTRKdAxje0ob6IkyWr3ZCAouGJKcva5LdmIicINytJ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798643645; v=1; x=1799248445;
 b=LJbLMCuXsjJ3Gvc1OBWtJDt1R4KITx//6wRmWSwFpb82lpDFunB/6r25spV2VUEH6B7FEzmO
 tIFzURuMJ0be8Ins/PPsxh7pgOGO59FC53PfMmeTrM1NqgdsRfo/Dp3Qt/4A0lW1gU1tM/7jKro
 5qLWq39sWq2C4bxPFguiLpa8=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1115f30ab1f8f0ce;
	Wed, 30 Dec 2026 15:14:04 +0000
X-Mizu-Trace-ID: 1115f30ab1f8f0ce
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v2 0/3] mptcp: sched: atomically update scheduler sysctl
Date: Wed, 30 Dec 2026 23:13:55 +0800
Message-ID: <20261230151358.573405-1-gang.yan@linux.dev>
X-Mailer: git-send-email 2.43.0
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

From: Gang Yan <yangang@kylinos.cn>

Changelog:
v2:
 Patch 1:
  - Clarify the accepted-connection race and drop the Fixes tag in commit
    message.

 Patch 2:
  - Commit message: clarify that the race is only possible with BPF
    schedulers, drop the unsupported KCSAN reference, and replace 'Closes'
    with 'Link'.
  - Remove the unnecessary NULL/error paths, and move the default
    scheduler declaration in protocol.h.

 Patch 3 (new):
  - Add documentation for the scheduler lifetime and replacement
    behavior. Although the TCP congestion-control documentation does not
    describe similar behavior, it's better to document it here I think.

v1:
 Link: https://lore.kernel.org/mptcp/20261223075540.102789-1-gang.yan@linux.dev/
Gang Yan (3):
  mptcp: sched: fallback to the default scheduler
  mptcp: sched: change scheduler sysctl atomically
  mptcp: doc: describe scheduler pinning

 Documentation/networking/mptcp-sysctl.rst |  5 +++
 net/mptcp/ctrl.c                          | 47 +++++++++++++++++------
 net/mptcp/protocol.c                      |  6 +--
 net/mptcp/protocol.h                      |  9 +++--
 net/mptcp/sched.c                         | 16 ++++----
 5 files changed, 56 insertions(+), 27 deletions(-)

-- 
2.43.0

