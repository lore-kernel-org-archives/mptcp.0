Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012547;
	b=pVrUe+dECG9OAXsJG/2X0nKxb/Zy5KeepbnE0LRCqeoU9Pb1H/Vyslzo3e0DxLlkgn0J
	 m+WVmuPYUPHExic5qZjE9n1fLo6RrJ1I+wZkcIIU/v/EdCNFaMn74gyK4VLwxnhHukbOy
	 xODJvIDGHSzrsa1Vd3MvU2Rog17/CWEjAngymS1jn/WD+ekfmN3uhrs2UGZGWCNCu1NPB
	 f6+NeIHPJAUYwl1qShjhwoQ4ZJ+LPfd3VBAWmD2QlKflQ5X9janwa9xtGWJmWyTYf6RCM
	 bnNz/wcnSiq+f81AxZVOE/3GxHANROCUnHdwUK82YyWjkjahiI4Ckk3Yy0br0t6f7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012547;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vdSNYmtzCqzWNuRtYqH1+dB2NCmMG6OVPrJ+AzX5pMs=;
	b=Vw+3astMZAeN9hAd7WSZR0doKqICOR/BGVYkMm2Z2huCMNaFvdxzcImzt1m2WVrx4vuC
	 /W/7cfiuFF7oQiK08qdcHRhOW1HtwbASW5fWFJfhUaGiFEUCCsGMqQahKpuDr70hHDM/G
	 cU3TzqH+8dW7uZSYOTlfUhE4G0j9aZAiQ5lOPC8DqQHCGK6xEqaq0zRDtIMYh8T2h9U/+
	 UsHz+Pa/tT3eVJwdBda/ZreQULrbtLhpcieOSrgqmAeUwurQN04rFHzRY/zx8ETDuAqRh
	 Csz6A/rhtWnJNAOhAHFv7RnbOJgptpxNM7RFYVuk52O4bd3uq8NJGWXuDM+4iU62FvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C4xinHGY;
	arc=none smtp.remote-ip=91.218.175.210
Received: from mta0.migadu.com (out-210.mta0.migadu.com [91.218.175.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C525606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 07:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C525606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C4xinHGY
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=aFhW6clAD1EEdJh+CCsJ63a3Hd3kPAs4IOnLogDbHMs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798012544; v=1; x=1798617344;
 b=C4xinHGYG5c7xPCx9fWY6uXPchWGOPu7iSAwq7kMmIfXUEWkcdBLWz34vu79EFkWtpoq37hK
 pRpQuMAABlrn8Vu8ladNLhGgEAwDj/0Bna84gDlB7lmmQhKKiZDur/jULNl5zWOeUhcTNTj1/Fp
 1q2feG4L+EcaK9b7P/oRQvII=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8bd4058a5d0ab71b;
	Wed, 23 Dec 2026 07:55:43 +0000
X-Mizu-Trace-ID: 8bd4058a5d0ab71b
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 0/2] mptcp: sched: atomically update scheduler sysctl
Date: Wed, 23 Dec 2026 15:55:38 +0800
Message-ID: <20261223075540.102789-1-gang.yan@linux.dev>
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

Hi,

This series is a follow-up to the scheduler part of the following
series:

https://lore.kernel.org/mptcp/cover.1790147728.git.yangang@kylinos.cn/

The original series covered both scheduler and path manager changes.
The path manager changes still need further work, so this series
separates the scheduler changes and submits them first.

The scheduler sysctl currently stores the scheduler name in a per-netns
character buffer. Concurrent readers can observe a partially updated
name. Store a pointer to the immutable struct mptcp_sched_ops instead,
and keep the selected provider referenced for the lifetime of the
namespace.

This series:
  - Patch 1: Falls back to the default scheduler if taking a reference on the
    selected scheduler fails.
  - Patch 2: Stores the selected scheduler as an RCU-protected ops pointer and
    updates the sysctl handling accordingly.

Changelog:
  - Submit only the scheduler changes.
  - Add fallback to the default scheduler when the selected provider
    reference cannot be acquired.
  - Use 'RCU_INITIALIZER' and unrcu_pointer() to satisfy Sparse when
    atomically replacing the __rcu scheduler pointer with xchg().
  - Add a comment above 'mptcp_sched_default' like mptcp_pm_kernel.

Gang Yan (2):
  mptcp: sched: fallback to the default scheduler
  mptcp: sched: change scheduler sysctl atomically

 net/mptcp/ctrl.c     | 64 +++++++++++++++++++++++++++++++++++---------
 net/mptcp/protocol.c |  6 +----
 net/mptcp/protocol.h |  8 +++---
 net/mptcp/sched.c    | 16 ++++++-----
 4 files changed, 66 insertions(+), 28 deletions(-)

-- 
2.43.0

