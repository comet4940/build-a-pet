from PIL import Image
N=31; S=4
def inside(x,y):
    # face: slightly wide ellipse with a flatter bottom
    cx,cy=15,17.5
    dx=(x-cx)/12.6; dy=(y-cy)/(9.6 if y<cy else 8.6)
    if dx*dx+dy*dy<=1: return True
    # ears: triangles (left a bit taller, like the drawing)
    def tri(p,a,b,c):
        def s(p1,p2,p3): return (p1[0]-p3[0])*(p2[1]-p3[1])-(p2[0]-p3[0])*(p1[1]-p3[1])
        d1,d2,d3=s(p,a,b),s(p,b,c),s(p,c,a)
        return not ((d1<0 or d2<0 or d3<0) and (d1>0 or d2>0 or d3>0))
    if tri((x,y),(4,2),(3.5,13),(11.5,10)): return True
    if tri((x,y),(26,3),(26.5,13),(18.5,10)): return True
    return False
def make(fill,line,cheek=None,fname='pet'):
    im=Image.new('RGBA',(N,N),(0,0,0,0));px=im.load()
    for y in range(N):
        for x in range(N):
            if inside(x,y):
                edge=any(not inside(x+dx,y+dy) for dx,dy in((1,0),(-1,0),(0,1),(0,-1)))
                px[x,y]=line if edge else fill
    # inner ears
    for (x,y) in [(5,5),(5,6),(6,6),(5,7),(6,7),(7,8),(6,8),(25,6),(25,7),(24,7),(25,8),(24,8),(23,9),(24,9)]:
        px[x,y]=cheek or fill
    # eyes: vertical lines
    for y in (14,15,16): px[10,y]=line; px[20,y]=line
    # nose
    for x in (14,15,16): px[x,19]=line
    px[15,20]=line
    px[15,21]=line
    # mouth: wide flat line
    for x in range(10,21): px[x,22]=line
    if cheek:
        for x,y in [(7,19),(8,19),(22,19),(23,19)]: px[x,y]=cheek
    big=im.resize((N*S,N*S),Image.NEAREST)
    bg=Image.new('RGB',big.size,(0,0,0));bg.paste(big,(0,0),big)
    bg.save(f'{fname}_124.png')
    im.resize((N*16,N*16),Image.NEAREST).save(f'{fname}_preview.png')
    return bg
a=make((245,245,240,255),(30,30,35,255),(250,170,180,255),'pet_white')
b=make((255,170,90,255),(60,30,20,255),(255,120,120,255),'pet_orange')
c=make((150,150,160,255),(30,30,35,255),(250,170,180,255),'pet_gray')
o=Image.new('RGB',(124*3+40,124+20),(40,40,40))
for i,im in enumerate([a,b,c]): o.paste(im,(10+i*(124+10),10))
o.resize((o.width*3,o.height*3),Image.NEAREST).save('compare.png')

# --- Mootoo: orange tabby ---
def tabby():
    fill=(255,170,90,255); line=(60,30,20,255); stripe=(214,112,40,255); pink=(255,120,120,255)
    im=Image.open('pet_orange_preview.png').resize((N,N),Image.NEAREST).convert('RGBA'); px=im.load()
    # forehead "M" stripes and cheek stripes
    for x,y in [(13,10),(13,11),(15,10),(15,11),(15,12),(17,10),(17,11),
                (4,16),(5,16),(4,18),(5,18),(25,16),(26,16),(25,18),(26,18)]:
        if px[x,y][:3]==fill[:3]: px[x,y]=stripe
    big=im.resize((N*S,N*S),Image.NEAREST)
    for bgc,name in [((0,0,0),'mootoo_black'),((255,244,230),'mootoo_cream')]:
        bg=Image.new('RGB',big.size,bgc);bg.paste(big,(0,0),big);bg.save(name+'.jpg',quality=95,subsampling=0)
    im.resize((N*16,N*16),Image.NEAREST).save('mootoo_preview.png')
tabby()
