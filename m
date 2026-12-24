Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798101471;
	b=3JazdDHjkN7BDysbrwZorEV9se8sO7wsLb2LAlL/OfrDepD1mThGy3CkPUBh54IUn2BM
	 9c4I8ydbjG/C9B+oH6prlLVMwJ6jvLaDDyg5afP8dPIvwh8ybkYCn2a2Pp7uv0a25QUQl
	 4CZHbDyxGS/Muobbl5SfBpfcF07rTtya6UAWm0CDqHD2N1k7oP0CG9WzeDUEX2rOF/VDm
	 dTq31XeKtmXoWxJ17RsgVUzh3ZyO2uJe0jgX2Ojh099CKjRG40G9GRVAThJ0Wv+PvgKhu
	 kupcP4pMHT7Hfq+RYAw7+mvJAionhm4IKJcvteF6asdLXkFVD0iOK/A8/lyJgOoSd+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101471;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=Z5N63Y64qdeCmko3U4Gnm7XqwardWpico3bCqSJoeAQ=;
	b=bgovB+HXgQfHlzPSetzRcws3GMLfiQa+2zYSgOU3mcqRwybzAPQp9kCIRF6xrKIa8CRK
	 gnj8G167uqHUJL4jHC+3u8OLfxJC3lsLkvvaA8HiLyhV3502Q5PauCCx6FITt5dFXFZS6
	 xYkcrO+R9C5O/YNK3Kd+tNH/frF4gcNeogvGrYasYOyHMW3z3i/LlBP+MGBGqzdjrj3Yy
	 A1C/3Upuf+HYG5U3TQknHb21+RZGE2kQcqla0Lym4ooPtFVGFhGepVYnAFmsMqSB3bTYD
	 I3JEfAnzSLRiWoDI9w9jwz7pXHht6eglhH2XZ+V6XfyRsy+r6X4fdx1JCPRcxSVXsgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.54
Received: from sender6-of-o54.zoho.com (sender6-of-o54.zoho.com [165.173.180.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC64606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798101468; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nJnG8Exw3DxWCEPFaJRop12OVJfwAePefRpzQzAVl77bFxHiezAjHDysMSIZLq65tf2XgiUbk3czfaA4bEuFGRJn+9VJaxWb7q+gGQNmV+KS9rB8g7TjByzruAgWNZ46WN7+o10DGQbCv7P78Eofv9Oj7fDsRqJwrJUCz7alOWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798101468; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Z5N63Y64qdeCmko3U4Gnm7XqwardWpico3bCqSJoeAQ=; 
	b=Hi+hhArCfi8lqgytuVr4h2iHGTbKAXN07K7hqVfEc2++OwPVN41JnYwxFsqeQgXBJEadB6MfE5f4tZEgxknQiM7JkgtfTky1jge9CXmQD4Ac8x3VnkH0jyw1sfCUEOmwBomutKqWB8iVkSY74j4IWmQzCW2kCuZZ96dRpZrlVTE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=jtdgxpUxzuZujr27rny9iFb2PgePZmVXlPeJ/+6jkus89gGf8NOnkzbSYU3mAzdae8mjZ/CT1etcQ8dWbJVrdV4KuVn7BTVQa85FurYoxT7G/lVzBWphuaY83buS+1MPT8oNgq3XOKCvXAgyFFBvoMIRJ1O2ztAM65FsJEEzXbs=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=Z5N63Y64qdeCmko3U4Gnm7XqwardWpico3bCqSJoeAQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798101465492649.6160459635726;
	Thu, 24 Dec 2026 00:37:45 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v10 0/2] mptcp: scheduler-controlled subflow avoidance
Date: Thu, 24 Dec 2026 14:07:30 +0530
Message-ID: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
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
X-ZohoMailClient: External

This series adds support for BPF packet schedulers to mark MPTCP
subflows as avoided.

The new mptcp_subflow_set_avoid() kfunc allows BPF schedulers to
control the avoid state of individual subflows. The default send
and retransmission scheduling paths prefer non-avoided subflows
when available, while retaining fallback behaviour when all
available subflows are avoided.

The avoid state is also exposed through MPTCP diagnostics.

The second patch adds a BPF selftest that verifies scheduler-controlled
subflow avoidance using MPTCP_FULL_INFO statistics.

Changes in v10:
- Rebased onto the latest mptcp_net-next export baseline.
- Preserved newer fields in mptcp_subflow_context.
- Normalized the avoid argument in the new kfunc.
- Updated the selftest to verify traffic using MPTCP_FULL_INFO.

Testing:
- Kernel build: PASS.
- MPTCP BPF scheduler objects and skeletons: PASS.
- Targeted mptcp/avoid selftest: PASS.
- Two subflows established successfully.
- Primary path carried data; avoided path carried zero bytes.
- plain_c_mptcp_subflow: SKIP (not built).

Kalpan Jani (2):
  mptcp: sched: add subflow avoid flag for BPF schedulers
  selftests: mptcp: bpf: exercise the subflow avoid flag

 include/uapi/linux/mptcp.h                    |   1 +
 net/mptcp/bpf.c                               |   1 +
 net/mptcp/diag.c                              |   2 +
 net/mptcp/protocol.c                          |  76 +++++---
 net/mptcp/protocol.h                          |   3 +
 net/mptcp/sched.c                             | 131 ++++++++++++--
 tools/testing/selftests/bpf/network_helpers.c | 168 +++++++++++++++++-
 tools/testing/selftests/bpf/network_helpers.h |  16 ++
 .../testing/selftests/bpf/prog_tests/mptcp.c  |  76 ++++++--
 .../selftests/bpf/progs/mptcp_bpf_avoid.c     |  74 ++++++++
 10 files changed, 490 insertions(+), 58 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c

-- 
2.43.0

