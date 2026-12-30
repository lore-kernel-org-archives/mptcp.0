Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661910;
	b=arFB4irvy03ReJ7YhgJ7fQXwbuEXuTBoTgVuRXrRk9u9PmIG1DhyQA8om8nig2Xjt0ND
	 m4Muua+TT/nLO1tVE1/G7mz5edpxV2Svkqat8EuKFpd4MK6obHTBaDASYI9QPSXdQsBRc
	 F6LWN0mzIZTCOeR7b4ZqYBZbAMmRib7wow4qXIoHBVV5F06yN3vlEerHtUlCCbHkJ7XXs
	 Xpzenn3b3APpDxlx5o0GwEkZi6J16LCa6/USv3M0BlF7TO82joKhKBYRsTz4tb5UNvoIZ
	 QeGSZLX/h5EnygFDc8KLVNDlSECswg7mGpjbMi0SNeuo7Ekn0/32/+P5JJjGmfI7e/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661910;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=46jUhQzoPXiZObfKZwPJjUDqC4BlbrRGxeAZtj4o1Gs=;
	b=d0h0hl1NjA+5letkKvPrbVMrtpDiJKNPRFPDhkifi4VoyY+I3S3WfBW4PNzDlLN4n7nw
	 Repd8tZqthS+RB29hrSWPUMyZ/8KjN+y5P26nYlTITbX85r6BnqVId0/D56rwHPnTxOob
	 OMkNwkENjU6O8xsxGl6jGd/J/LJUPKNwIQZ+wkhp+BDUYn/IKt2k5/qu6emBo3KIcXAWd
	 qOKE4o+THzNB171cnoFm/RGMoMHDLgG5DfvRvBLxOfepERBvIfLw7ZowWDHEDuUtk5faB
	 TIcM98Y45ou93GeOvfHRGVMbdNQ1iwEFPH8yU4jkoAC7u4X5ctfHLwwfrB0TMzQrgbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=lxjlRzy1;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0F6606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 20:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0F6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=lxjlRzy1
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B5140E34E5;
	Wed, 30 Dec 2026 20:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661906;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=46jUhQzoPXiZObfKZwPJjUDqC4BlbrRGxeAZtj4o1Gs=;
	b=lxjlRzy11z+0hS/1bRqWCuVNEgWNBvQQu+4Hd1nVAYHHR+5lsw2YwVKRxTNED1Cqbn0PXL
	CVT2kQ14fBTeTtM/FOHZj2AU0xOf8F4K2z+M7rouCRJFxt5bHAhImzsFR5e6ZZxb1tT2aA
	1sUCiD4hGYGJn4Kf+VRVIu9fU0nzKqcZ57NEvrXYhLUSpmYnbRr/JuVTG+yiP4IJtElZyT
	b5nbGx8JKa4yStBoV3AlLxGCLhutoMYvCT/tDFOZ2Rv+H5eSkvGwOycXa2uaZHaifg+whQ
	mThT0nKtT1m3V3XC0Bi+d/fiFmazu4wxy//JKQHBkWFcOxqKGFbnkKgvKowKaA==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Wed, 30 Dec 2026 17:18:21 -0300
Subject: [PATCH] selftests: mptcp: diag: Wait for all listeners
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net>
X-B4-Tracking: v=1; b=H4sIAAxnNWsC/yXN3QrCMAyG4VsZOTa4djrBW5Eh/cm2yKylqSKM3
 bvtPHw/wpMVhBKTwLVZIdGHhV+hhDo04GYTJkL2pUG3ule6a1FoGTNJFgyU8Rmzi+jZTPeFJVO
 gJOjU6eL6TrVnb6BAMdHI3/3Jbfi3vO2DXK5yvbBGCG0ywc112tVj8WHbfnGAMd2iAAAA
X-Change-ID: 20261230-selftests-net-mptcp-diag_listeners-c147c63105da
To: Matthieu Baerts <matttbe@kernel.org>, 
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661904; l=2551;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=/Cs/VhxVbZob+8Z5/uZEQZ+2Xgh/unLhf1HGjVJh10M=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHsJmyyLjNCvaIZf4QR+qPc2P00raQkaYf8txT9tBzEpFfSfBnoK8GtiCVmU/MZtXrIUYKxU8F0
 gdB1qltIY5go=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

The "many listener sockets" check starts 100 mptcp_connect servers in the
background and only waits for the last port to listen before counting the
listening sockets. The servers are independent processes, so the earlier
ones are not guaranteed to be listening when the last one is. On a loaded
or low-CPU machine, ss then reports fewer than 100 sockets and both "many
listener sockets" subtests fail, e.g.:

  31 many listener sockets - mptcp      [FAIL] expected 100 found 88
  32 many listener sockets - subflows   [FAIL] expected 100 found 98

Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
replaced a wait for each port with this wait for the last one, since
listing all sockets once per port is slow enough on debug kernels for the
listeners to reach their poll timeout.

Instead, count the listening TCP sockets with one ss call every 100 ms
until all servers are listening, for at most 10 seconds.

This was reproduced in a VM with a single vCPU and CPU load, with 2
failures in 10 runs. With the script and three busy loops pinned to a
single CPU, the old check failed 1 of 5 runs and the new one passed 15 of
15.

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
 tools/testing/selftests/net/mptcp/diag.sh | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/mptcp/diag.sh b/tools/testing/selftests/net/mptcp/diag.sh
index 27cbda68144e..f4773d4c5dfd 100755
--- a/tools/testing/selftests/net/mptcp/diag.sh
+++ b/tools/testing/selftests/net/mptcp/diag.sh
@@ -92,6 +92,18 @@ chk_listener_nr()
 	__chk_nr "ss -nlHtON $ns | wc -l" "$expected" "$msg - subflows"
 }
 
+# The servers start in the background, wait until all of them are listening.
+wait_listener_nr()
+{
+	local expected=$1
+	local i
+
+	for i in $(seq 100); do
+		[ "$(ss -nlHtON $ns | wc -l)" -ge "$expected" ] && return
+		sleep 0.1
+	done
+}
+
 wait_msk_nr()
 {
 	local condition="grep -c token:"
@@ -433,7 +445,7 @@ for I in $(seq 1 $NR_SERVERS); do
 	ip netns exec $ns ./mptcp_connect -p $((I + 20001)) \
 		-t ${timeout_poll} -l 0.0.0.0 >/dev/null 2>&1 &
 done
-mptcp_lib_wait_local_port_listen $ns $((NR_SERVERS + 20001))
+wait_listener_nr $NR_SERVERS
 
 chk_listener_nr $NR_SERVERS "many listener sockets"
 

---
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
change-id: 20261230-selftests-net-mptcp-diag_listeners-c147c63105da

Best regards,
--  
Ricardo B. Marlière (SUSE) <ricardo@marliere.net>

